class DailyBillingJob < ApplicationJob
  queue_as :default

  def perform(rescue_invoice_id: nil)
    if rescue_invoice_id
      retry_invoice(rescue_invoice_id)
    else
      process_daily_billing
    end
  end

  private

  def retry_invoice(invoice_id)
    invoice = Invoice.find(invoice_id)
    billing_date = Date.new(invoice.year, invoice.month, 1)
    Billing::BillingService.process_client_invoice(invoice.client, billing_date)
  end

  def process_daily_billing
    Billing::DailyBillingService.call(date: Date.current)
  end
end
