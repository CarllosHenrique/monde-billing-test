module Payment
  class PaymentContext
    def initialize(strategy)
      @strategy = strategy
    end

    def process_payment(invoice, client)
      @strategy.process(invoice, client)
    end
  end
end
