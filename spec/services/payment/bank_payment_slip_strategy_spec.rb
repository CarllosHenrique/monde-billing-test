require 'rails_helper'

RSpec.describe Payment::Strategies::BankPaymentSlipStrategy, type: :service do
  let(:invoice) { create(:invoice) }
  let(:client) { invoice.client }

  describe 'class methods' do
    it 'returns the correct key' do
      expect(described_class.key).to eq(:bank_payment_slip)
    end

    it 'returns the correct label' do
      expect(I18n).to receive(:t).with("payment.strategies.bank_payment_slip").and_return("Boleto bancário")
      expect(described_class.label).to eq("Boleto bancário")
    end
  end

  describe '#process' do
    it 'logs the processing without raising error in production' do
      allow(Rails).to receive(:env).and_return(ActiveSupport::StringInquirer.new("production"))
      expect(Rails.logger).to receive(:info).with("Payment::Strategies::BankPaymentSlipStrategy for Invoice ##{invoice.id} and Client ##{client.id}")
      described_class.new.process(invoice, client)
    end

    it 'may raise System unavailable in development' do
      allow(Rails).to receive(:env).and_return(ActiveSupport::StringInquirer.new("development"))
      allow_any_instance_of(Object).to receive(:rand).and_return(0.05) # Simula 5% de chance de falha
      expect { described_class.new.process(invoice, client) }.to raise_error("System unavailable")
    end

    it 'does not raise error in development if rand is high' do
      allow(Rails).to receive(:env).and_return(ActiveSupport::StringInquirer.new("development"))
      allow_any_instance_of(Object).to receive(:rand).and_return(0.2) # Simula 20%, acima de 10%
      expect(Rails.logger).to receive(:info).with("Payment::Strategies::BankPaymentSlipStrategy for Invoice ##{invoice.id} and Client ##{client.id}")
      described_class.new.process(invoice, client)
    end
  end
end
