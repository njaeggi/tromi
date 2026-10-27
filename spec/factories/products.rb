# frozen_string_literal: true

FactoryBot.define do
  factory :product do
    sequence(:sku) { "PRODUCT-#{it}" }
    name { "Denim Jacket" }
    line { "U" }
    collection
    manufacturing_country { "CH" }
    care_instructions { "Wash inside out\nWash with similar colours" }
  end
end
