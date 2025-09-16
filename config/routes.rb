Rails.application.routes.draw do
  root 'home#index'
  resources :players
  resources :teams
  
  # Tournament routes (handled by home controller)
  post 'tournament/get_teams', to: 'home#get_teams'
  post 'tournament/start', to: 'home#start_tournament'
  post 'tournament/reset', to: 'home#reset_tournament'
  
  # Populate routes
  get 'populate', to: 'populate#index', as: 'populate_index'
  post 'populate', to: 'populate#create'
  delete 'populate', to: 'populate#destroy_all'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
