# frozen_string_literal: true

FactoryBot.define do
  factory :product do
    sequence(:sku) { "PRODUCT-#{it}" }
    name { "Denim Jacket" }
    line { "U" }
    collection { "Spring 2027" }
    country_of_origin { "CH" }
    care_instructions { "Wash inside out\nWash with similar colours" }
    washing { "machine_30_gentle" }
    bleaching { "do_not_bleach" }
    tumble_drying { "do_not_tumble_dry" }
    ironing { "medium" }
    professional_cleaning { "dry_clean_p" }
  end
end
