# frozen_string_literal: true

Rails.application.routes.draw do
  resource :session
  resources :materials, except: :show

  get "cut/:material_id" => "materials/cuts#new", as: :cut
  post "cut/:material_id" => "materials/cuts#create"

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
end
