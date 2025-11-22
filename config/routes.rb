Rails.application.routes.draw do
  devise_for :users, defaults: { format: :json }

  namespace :api do
    namespace :v1 do
      resources :doctors, only: [:index]
      resources :appointments, only: [:create, :show]
    end
  end
end
