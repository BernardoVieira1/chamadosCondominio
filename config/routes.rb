Rails.application.routes.draw do
  resources :ticket_statuses
  resources :ticket_types

  resources :tickets do
    resources :comments
    member do
      patch :close
      patch :update_status
    end
  end

  resources :units
  resources :blocks
  get "home/index"

  devise_for :users, skip: [ :registrations ]

  resources :users do
    member do
      post :assign
      delete :unassign
      post :assign_ticket_type
      delete :unassign_ticket_type
    end
  end

  root to: "home#index"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
end
