# frozen_string_literal: true

Rails.application.routes.draw do
  namespace 'api' do
    namespace 'v1' do
      resources :currencies, only: [] do
        collection do
          post :convert
          get :rates
        end
      end
    end
  end

  root to: 'dashboard#index'

  resources :currencies, only: [] do
    collection do
      post :convert
      get :chart
    end
  end
end
