require 'rails_helper'

RSpec.describe LocalesController, type: :controller do
  describe 'POST #update' do
    context 'with valid locale parameter' do
      before do
        post :update, params: { lang: 'pt-BR' }
      end

      it 'sets the locale in the session' do
        expect(session[:locale]).to eq('pt-BR')
      end

      it 'redirects back to the previous page' do
        expect(response).to redirect_to(root_path)
      end
    end
  end
end
