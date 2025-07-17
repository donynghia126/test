Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post 'login', to: 'sessions#create'
      resources :messages, only: [:index, :create, :update, :destroy]
      resources :meruproducts, only: [:index, :create]
    end
  end
end