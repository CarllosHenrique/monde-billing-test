require 'rails_helper'

RSpec.describe ClientsController, type: :controller do
  let(:valid_attributes) { attributes_for(:client) }
  let(:invalid_attributes) { attributes_for(:client, name: nil) }

  describe 'GET #index' do
    it 'assigns all clients as @clients' do
      client = create(:client)
      get :index
      expect(assigns(:clients)).to match_array([ client ])
    end
  end

  describe 'GET #show' do
    it 'assigns the requested client as @client' do
      client = create(:client)
      get :show, params: { id: client.id }
      expect(assigns(:client)).to eq(client)
    end
  end

  describe 'GET #new' do
    it 'assigns a new client as @client' do
      get :new
      expect(assigns(:client)).to be_a_new(Client)
    end
  end

  describe 'GET #edit' do
    it 'assigns the requested client as @client' do
      client = create(:client)
      get :edit, params: { id: client.id }
      expect(assigns(:client)).to eq(client)
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      it 'creates a new client' do
        expect {
          post :create, params: { client: valid_attributes }
        }.to change(Client, :count).by(1)
      end

      it 'redirects to the created client with notice' do
        post :create, params: { client: valid_attributes }
        expect(response).to redirect_to(client_path(assigns(:client)))
        expect(flash[:notice]).to eq('Cliente criado com sucesso')
      end
    end

    context 'with invalid parameters' do
      it 'does not save the new client' do
        expect {
          post :create, params: { client: invalid_attributes }
        }.to_not change(Client, :count)
      end

      it 're-renders the new template' do
        post :create, params: { client: invalid_attributes }
        expect(response).to render_template(:new)
      end
    end
  end

  describe 'PATCH #update' do
    let(:client) { create(:client) }
    let(:new_attributes) { { name: 'Updated Client' } }

    context 'with valid parameters' do
      it 'updates the requested client' do
        patch :update, params: { id: client.id, client: new_attributes }
        client.reload
        expect(client.name).to eq('Updated Client')
      end

      it 'redirects to the client with notice' do
        patch :update, params: { id: client.id, client: new_attributes }
        expect(response).to redirect_to(client_path(client))
        expect(flash[:notice]).to eq('Cliente atualizado com sucesso')
      end
    end

    context 'with invalid parameters' do
      it 'does not update the client' do
        patch :update, params: { id: client.id, client: invalid_attributes }
        client.reload
        expect(client.name).to_not be_nil
      end

      it 're-renders the edit template' do
        patch :update, params: { id: client.id, client: invalid_attributes }
        expect(response).to render_template(:edit)
      end
    end
  end

  describe 'DELETE #destroy' do
    let!(:client) { create(:client) }

    it 'destroys the requested client' do
      expect {
        delete :destroy, params: { id: client.id }
      }.to change(Client, :count).by(-1)
    end

    it 'redirects to the clients list with notice' do
      delete :destroy, params: { id: client.id }
      expect(response).to redirect_to(clients_path)
      expect(flash[:notice]).to eq('Cliente removido com sucesso')
    end
  end
end
