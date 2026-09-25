# frozen_string_literal: true

FactoryBot.define do
  factory :fabric, class: "Material::Fabric" do
    sequence(:sku) { "FABRIC-#{it}" }
    quantity { 10 }
    unit_cost { 10.5 }
    name { "Black Washed Denim" }
    composition { "100% Wool" }
    width { 150 }
    weight { 465 }
  end

  factory :thread, class: "Material::Thread" do
    sequence(:sku) { "THREAD-#{it}" }
    quantity { 40 }
    unit_cost { 41.25 }
    name { "Silk Thread" }
    composition { "100% Silk" }
    weight { 40 }
  end

  factory :ribbon, class: "Material::Ribbon" do
    sequence(:sku) { "RIBBON-#{it}" }
    quantity { 425 }
    unit_cost { 3.70 }
    name { "Cotton Twill Ribbon" }
    composition { "100% Cotton" }
    width { 3 }
  end

  factory :trim, class: "Material::Trim" do
    sequence(:sku) { "TRIM-#{it}" }
    quantity { 2310 }
    unit_cost { 0.3 }
    name { "Corozo Button" }
  end
end
