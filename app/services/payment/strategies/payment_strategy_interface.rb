module Payment
  module Strategies
    class PaymentStrategyInterface
      def self.key
        raise NotImplementedError, "must implement the 'key' class method"
      end

      def self.label
        raise NotImplementedError, "must implement the 'label' class method"
      end

      def process(_invoice, _client)
        raise NotImplementedError, "must implement the 'process' instance method"
      end
    end
  end
end
