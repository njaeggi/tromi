Rails.application.routes.draw do
  resource :session
  resources :materials, only: [ :index ]

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
end
