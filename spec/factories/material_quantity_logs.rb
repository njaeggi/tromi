# frozen_string_literal: true

FactoryBot.define do
  factory :material_quantity_log, class: "Material::QuantityLog" do
    material factory: :fabric
    user
    quantity { 2 }
  end
end
