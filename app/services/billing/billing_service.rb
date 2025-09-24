module Billing
  class BillingService
    MAX_RETRIES = 3

    def self.process_client_invoice(client, date)
      return unless client.present?

      invoice = find_or_create_invoice(client, date)
      return if invoice.paid?

      handle_payment_attempt(invoice, client)
    end

    private

    def self.find_or_create_invoice(client, date)
      Invoice.find_or_create_by!(client: client, year: date.year, month: date.month) do |inv|
        inv.status = :pending
        inv.payment_method_key = client.payment_method_key
        inv.metadata_retry_count ||= 0
      end
    end

    def self.handle_payment_attempt(invoice, client)
      client.with_lock do
        invoice.reload
        return if invoice.paid?

        attempt = (invoice.metadata_retry_count || 0) + 1

        begin
          execute_payment_and_update_invoice(invoice, client, attempt)
        rescue => e
          handle_failure(invoice, client, attempt, e)
        end
      end
    end

    def self.execute_payment_and_update_invoice(invoice, client, attempt)
      strategy_class = Payment::PaymentRegistry.fetch(client.payment_method_key.to_s)
      payment_context = Payment::PaymentContext.new(strategy_class.new)
      payment_context.process_payment(invoice, client)

      invoice.update!(status: :paid, error_message: nil, metadata_retry_count: attempt)
      Rails.logger.info("
        [BILLING] SUCCESS | Client: #{client.id}, Invoice: #{invoice.id}, Method: #{client.payment_method_key}"
      )
    end

    def self.handle_failure(invoice, client, attempt, error)
      invoice.update!(status: :failed, error_message: error.message, metadata_retry_count: attempt)
      Rails.logger.error(
        "[BILLING] FAILURE | Client: #{client.id}, Invoice: #{invoice.id}, Error: #{error.class.name} - #{error.message}"
      )

      schedule_retry(invoice) if attempt < MAX_RETRIES
    end

    def self.schedule_retry(invoice)
      delay = 5.minutes * (2 ** (invoice.metadata_retry_count || 0))
      DailyBillingJob.set(wait: delay).perform_later(rescue_invoice_id: invoice.id)
    end
  end
end
