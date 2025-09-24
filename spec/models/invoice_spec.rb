require 'rails_helper'

RSpec.describe Invoice, type: :model do
  let(:client) { create(:client) }

  describe 'associations' do
    it 'belongs to a client' do
      invoice = create(:invoice, client: client)
      expect(invoice.client).to eq(client)
    end
  end

  describe 'enum status' do
    it 'defines the status enum with correct values' do
      # Ajuste para verificar os valores como strings, conforme o comportamento padrão do enum no Rails 8
      expect(described_class.statuses).to eq("pending" => "pending", "paid" => "paid", "failed" => "failed")
    end

    it 'sets default status to pending' do
      invoice = create(:invoice)
      expect(invoice.status).to eq("pending")
    end

    it 'allows transition to paid' do
      invoice = create(:invoice)
      invoice.paid!
      expect(invoice.status).to eq("paid")
    end

    it 'allows transition to failed' do
      invoice = create(:invoice)
      invoice.failed!
      expect(invoice.status).to eq("failed")
    end
  end

  describe 'validations' do
    it 'requires year to be present' do
      invoice = build(:invoice, year: nil)
      expect(invoice).not_to be_valid
      expect(invoice.errors[:year]).to include("não pode ficar em branco")
    end

    it 'requires month to be present' do
      invoice = build(:invoice, month: nil)
      expect(invoice).not_to be_valid
      expect(invoice.errors[:month]).to include("não pode ficar em branco")
    end

    it 'requires status to be present' do
      invoice = build(:invoice, status: nil)
      expect(invoice).not_to be_valid
      expect(invoice.errors[:status]).to include("não pode ficar em branco")
    end

    it 'validates month to be between 1 and 12' do
      invoice = build(:invoice, month: 13)
      expect(invoice).not_to be_valid
      expect(invoice.errors[:month]).to include("não está incluído na lista")

      invoice = build(:invoice, month: 0)
      expect(invoice).not_to be_valid
      expect(invoice.errors[:month]).to include("não está incluído na lista")

      invoice = build(:invoice, month: 6)
      expect(invoice).to be_valid
    end

    it 'is valid with valid attributes' do
      invoice = build(:invoice, client: client, year: 2025, month: 9, status: "pending")
      expect(invoice).to be_valid
    end
  end

  describe "uniqueness constraint" do
    it "prevents duplicate invoices for the same client, year, and month" do
      create(:invoice, client: client, year: 2025, month: 9)
      duplicate = build(:invoice, client: client, year: 2025, month: 9)

      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:client_id]).to be_present
    end
  end
end
