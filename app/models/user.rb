# frozen_string_literal: true

class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :material_quantity_logs, class_name: "Material::QuantityLog", dependent: :restrict_with_exception

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
