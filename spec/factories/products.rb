# frozen_string_literal: true

FactoryBot.define do
  factory :product do
    sequence(:sku) { "PRODUCT-#{it}" }
    name { "Denim Jacket" }
  end
end
