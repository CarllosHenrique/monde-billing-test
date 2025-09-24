require 'rails_helper'

RSpec.describe Billing::BillingService, type: :service do
  let(:client_card) { Client.create!(name: 'Client Card', email: 'card@example.com', due_day: 15,
                                     payment_method_key: 'card') }
  let(:date) { Date.new(2025, 9, 15) }

  it 'should process card payment successfully' do
    allow(Payment::PaymentRegistry).to receive(:fetch).with('card').and_return(Payment::Strategies::CardStrategy)
    allow_any_instance_of(Payment::PaymentContext).to receive(:process_payment).and_return(true)
    described_class.process_client_invoice(client_card, date)
    invoice = client_card.invoices.find_by(year: 2025, month: 9)
    expect(invoice.status).to eq('paid')
  end
end
