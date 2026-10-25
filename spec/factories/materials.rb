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
    manufacturer { "Pitti Raboni SRL" }
    supplier { "Sylkre SRL" }
    supplier_sku { "SYL-7K4Q2" }
    country_of_origin { "IT" }
    moq { 100 }
  end

  factory :button, class: "Material::Button" do
    sequence(:sku) { "BUTTON-#{it}" }
    quantity { 2310 }
    unit_cost { 0.3 }
    name { "Corozo Button" }
    composition { "100% Corozo" }
    width { 24 }
    manufacturer { "Pitti Raboni SRL" }
    supplier { "Sylkre SRL" }
    supplier_sku { "SYL-3M9X8" }
    country_of_origin { "IT" }
    moq { 100 }
  end

  factory :ribbon, class: "Material::Ribbon" do
    sequence(:sku) { "RIBBON-#{it}" }
    quantity { 425 }
    unit_cost { 3.70 }
    name { "Cotton Twill Ribbon" }
    composition { "100% Cotton" }
    width { 3 }
    manufacturer { "Pitti Raboni SRL" }
    supplier { "Sylkre SRL" }
    supplier_sku { "SYL-5T1R6" }
    country_of_origin { "IT" }
    moq { 100 }
  end

  factory :trim, class: "Material::Trim" do
    sequence(:sku) { "TRIM-#{it}" }
    quantity { 2310 }
    unit_cost { 0.3 }
    name { "Brass Zipper" }
    manufacturer { "Pitti Raboni SRL" }
    supplier { "Sylkre SRL" }
    supplier_sku { "SYL-9B2W4" }
    country_of_origin { "IT" }
    moq { 100 }
  end
end
