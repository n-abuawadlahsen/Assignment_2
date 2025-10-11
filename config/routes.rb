Rails.application.routes.draw do
  # Root path
  root "challenges#index"

  # Authentication routes
  get "signup", to: "users#new", as: "signup"
  get "login", to: "sessions#new", as: "login"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: "logout"

  # User routes
  resources :users, except: [:index] do
    member do
      get :badges
    end
  end

  # Dashboard
  get "dashboard", to: "dashboard#index", as: "dashboard"

  # Challenge routes
  resources :challenges do
    member do
      post :join
      delete :leave
      get :leaderboard
    end
    resources :progress_entries, only: [:new, :create, :edit, :update, :destroy], shallow: true
  end

  # Badge routes
  resources :badges, only: [:index, :show]

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA routes (optional)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
