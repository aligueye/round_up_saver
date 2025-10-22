Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  resources :round_ups do 
    get :pending, on: :collection
    get :transferred, on: :collection
  end
  resources :purchases, only: [:create, :index]
  # include trigger endpoint
  resources :transfers, only: [:index] do
    post :trigger, on: :collection
  end
  resources :users
  post "/login", to: "auth#login"
  delete "/logout", to: "auth#logout"
  get "/status", to: "auth#status"

  root "purchases#index"
end
