module Payment
  module PaymentRegistry
    extend self

    class Error < StandardError; end

    def all
      return [] unless defined?(::Payment::Strategies::PaymentStrategyInterface)
      ::Payment::Strategies::PaymentStrategyInterface.descendants.select { |klass| klass.is_a?(Class) }
    end

    def options_for_select
      all.map { |klass| [ klass.label, klass.key ] }
    end

    def fetch(key)
      all.find { |klass| klass.key.to_s == key.to_s } || raise(Error,
                                                               "Payment strategy with key '#{key}' not found")
    end
  end
end
