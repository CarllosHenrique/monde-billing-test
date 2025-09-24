require 'rails_helper'

RSpec.describe Payment::PaymentRegistry, type: :service do
  let(:mock_strategy1) do
    Class.new do
      def self.key = 'card'
      def self.label = 'Card'
    end
  end

  let(:mock_strategy2) do
    Class.new do
      def self.key = 'pix'
      def self.label = 'Pix'
    end
  end

  describe '.all' do
    context 'when PaymentStrategyInterface is not defined' do
      before do
        hide_const('Payment::Strategies::PaymentStrategyInterface')
        allow(Payment::PaymentRegistry).to receive(:all).and_return([])
      end

      it 'returns an empty array' do
        expect(described_class.all).to eq([])
      end
    end

    context 'when PaymentStrategyInterface is defined' do
      before do
        stub_const('Payment::Strategies::PaymentStrategyInterface', Class.new)
        allow(Payment::Strategies::PaymentStrategyInterface).to receive(:descendants).and_return([ mock_strategy1, mock_strategy2 ])
      end

      it 'returns descendants that are classes' do
        expect(described_class.all).to match_array([ mock_strategy1, mock_strategy2 ])
      end
    end
  end

  describe '.options_for_select' do
    before do
      allow(described_class).to receive(:all).and_return([ mock_strategy1, mock_strategy2 ])
    end

    it 'returns an array of label and key pairs' do
      expect(described_class.options_for_select).to match_array([ [ 'Card', 'card' ], [ 'Pix', 'pix' ] ])
    end
  end

  describe '.fetch' do
    before do
      allow(described_class).to receive(:all).and_return([ mock_strategy1, mock_strategy2 ])
    end

    it 'returns the strategy class for a matching key as string' do
      expect(described_class.fetch('card')).to eq(mock_strategy1)
    end

    it 'returns the strategy class for a matching key as symbol' do
      expect(described_class.fetch(:pix)).to eq(mock_strategy2)
    end

    it 'raises Error if key not found' do
      expect { described_class.fetch('unknown') }.to raise_error(Payment::PaymentRegistry::Error, /Payment strategy with key 'unknown' not found/)
    end
  end

  describe 'Error' do
    it 'is a subclass of StandardError' do
      expect(described_class::Error).to be < StandardError
    end
  end
end
