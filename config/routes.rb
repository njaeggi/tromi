# frozen_string_literal: true

Rails.application.routes.draw do
  resource :session
  resources :materials, except: :show

  get "materials/:material_id/deduct" => "materials/deductions#new", as: :deduct
  post "materials/:material_id/deduct" => "materials/deductions#create"

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
end
