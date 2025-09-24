module Payment
  module Strategies
    class CardStrategy < PaymentStrategyInterface
      def self.key
        :card
      end

      def self.label
        I18n.t("payment.strategies.card")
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
