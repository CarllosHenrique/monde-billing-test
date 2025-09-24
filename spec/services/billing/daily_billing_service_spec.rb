require 'rails_helper'

RSpec.describe Billing::DailyBillingService, type: :service do
  describe '.call' do
    let(:date) { Date.new(2025, 9, 15) }
    let!(:client) { create(:client, due_day: 15) }
    let(:other_client) { create(:client, due_day: 16) }

    before do
      allow(Billing::BillingService).to receive(:process_client_invoice)
    end

    it 'processes invoices for clients with matching due_day' do
      expect(Billing::BillingService).to receive(:process_client_invoice).with(client, date)
      described_class.call(date: date)
    end

    it 'does not process invoices for clients with non-matching due_day' do
      expect(Billing::BillingService).not_to receive(:process_client_invoice).with(other_client, date)
      described_class.call(date: date)
    end

    it 'uses Date.current when no date is provided' do
      allow(Date).to receive(:current).and_return(date)
      expect(Billing::BillingService).to receive(:process_client_invoice).with(client, date)
      described_class.call
    end

    it 'processes all matching clients in batches' do
      create_list(:client, 3, due_day: 15)
      expect(Billing::BillingService).to receive(:process_client_invoice).exactly(4).times
      described_class.call(date: date)
    end
  end
end
