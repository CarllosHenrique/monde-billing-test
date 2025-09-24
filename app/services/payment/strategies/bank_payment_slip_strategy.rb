module Payment
  module Strategies
    class BankPaymentSlipStrategy < PaymentStrategyInterface
      def self.key
        :bank_payment_slip
      end

      def self.label
        I18n.t("payment.strategies.bank_payment_slip")
      end

      def process(invoice, client)
        if Rails.env.development? && rand < 0.1
          raise "System unavailable"
        end
        Rails.logger.info("#{self.class.name} for Invoice ##{invoice.id} and Client ##{client.id}")
      end
    end
  end
end
