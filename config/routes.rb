# frozen_string_literal: true

Rails.application.routes.draw do
  resource :session
  resources :materials, except: :show

  get "materials/:material_id/deduct" => "materials/deductions#new", as: :deduct
  post "materials/:material_id/deduct" => "materials/deductions#create"
  get "materials/:material_id/qr_code" => "materials/qr_codes#show", as: :material_qr_code

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
end
