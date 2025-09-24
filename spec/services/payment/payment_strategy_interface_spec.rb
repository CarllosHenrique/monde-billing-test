require 'rails_helper'

RSpec.describe Payment::Strategies::PaymentStrategyInterface, type: :service do
  describe 'interface methods' do
    it 'raises NotImplementedError for key' do
      expect { described_class.key }.to raise_error(NotImplementedError, /must implement the 'key' class method/)
    end

    it 'raises NotImplementedError for label' do
      expect { described_class.label }.to raise_error(NotImplementedError, /must implement the 'label' class method/)
    end

    it 'raises NotImplementedError for process' do
      process_method = described_class.instance_method(:process)
      instance = described_class.allocate # Cria uma instância sem inicializar
      expect { process_method.bind(instance).call(nil, nil) }
        .to raise_error(NotImplementedError, /must implement the 'process' instance method/)
    end
  end
end
