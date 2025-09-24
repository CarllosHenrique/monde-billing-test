require 'rails_helper'

RSpec.describe BillingsController, type: :controller do
  describe 'GET #run_today' do
    context 'when DailyBillingJob succeeds' do
      before do
        allow(DailyBillingJob).to receive(:perform_now).and_return(true)
        get :run_today
      end

      it 'redirects to clients_path with success notice' do
        expect(response).to redirect_to(clients_path)
        expect(flash[:notice]).to eq('Faturamento executado com sucesso')
      end
    end

    context 'when DailyBillingJob fails' do
      before do
        allow(DailyBillingJob).to receive(:perform_now).and_raise(StandardError, 'Test error')
        get :run_today
      end

      it 'redirects to clients_path with failure alert' do
        expect(response).to redirect_to(clients_path)
        expect(flash[:alert]).to eq('Falha ao executar faturamento')
      end
    end
  end
end
