require 'rails_helper'

RSpec.describe InvoicesController, type: :controller do
  describe 'GET #index' do
    it 'assigns all invoices as @invoices' do
      invoice = create(:invoice)
      get :index
      expect(assigns(:invoices)).to match_array([ invoice ])
    end

    it 'includes client in the association' do
      invoice = create(:invoice)
      get :index
      expect(assigns(:invoices).first.client).to eq(invoice.client)
    end

    it 'limits to 200 invoices' do
      create_list(:invoice, 250)
      get :index
      expect(assigns(:invoices).size).to be <= 200
    end
  end
end
