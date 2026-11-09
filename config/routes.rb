# frozen_string_literal: true

Rails.application.routes.draw do
  resource :session
  resources :collections do
    resources :products, except: :index do
      resource :care_label, only: :show, module: :products
    end
  end
  resource :settings, only: [:edit, :update]

  resources :materials do
    get :qr_codes, on: :collection, to: "materials/qr_codes#index"

    scope module: :materials do
      resource :qr_code, only: :show
      # Printed on the QR codes, keep the path stable
      get :deduct, to: "deductions#new"
      post :deduct, to: "deductions#create"
    end
  end

  resources :quantity_logs, only: :index, module: :materials

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"
end
