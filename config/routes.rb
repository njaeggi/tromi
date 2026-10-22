# frozen_string_literal: true

Rails.application.routes.draw do
  resource :session
  resources :materials, except: :show
  resources :collections do
    resources :products, except: [:index, :show]
  end
  resource :settings, only: [:edit, :update]

  get "materials/:material_id/deduct" => "materials/deductions#new", as: :deduct
  post "materials/:material_id/deduct" => "materials/deductions#create"
  get "materials/qr_codes" => "materials/qr_codes#index", as: :material_qr_codes
  get "materials/:material_id/qr_code" => "materials/qr_codes#show", as: :material_qr_code

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
end
