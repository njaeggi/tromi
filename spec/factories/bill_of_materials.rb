# frozen_string_literal: true

FactoryBot.define do
  factory :bill_of_material do
    product
    material factory: :fabric
    quantity { 2.5 }
  end
end
