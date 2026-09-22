Rails.application.routes.draw do
  resource :session

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
end
