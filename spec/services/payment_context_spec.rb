require 'rails_helper'

RSpec.describe Payment::PaymentContext, type: :service do
  let(:strategy) { double('strategy') }
  let(:invoice) { double('invoice') }
  let(:client) { double('client') }
  let(:context) { described_class.new(strategy) }

  describe '#initialize' do
    it 'sets the strategy' do
      expect(context.instance_variable_get(:@strategy)).to eq(strategy)
    end
  end

  describe '#process_payment' do
    it 'delegates to the strategy process method' do
      expect(strategy).to receive(:process).with(invoice, client)
      context.process_payment(invoice, client)
    end
  end
end
