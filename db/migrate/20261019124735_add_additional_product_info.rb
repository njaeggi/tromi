# frozen_string_literal: true

class AddAdditionalProductInfo < ActiveRecord::Migration[8.1]
  CARE_SYMBOLS = {
    washing: [
      "machine_95",
      "machine_70",
      "machine_60",
      "machine_60_gentle",
      "machine_50",
      "machine_50_gentle",
      "machine_40",
      "machine_40_gentle",
      "machine_40_very_gentle",
      "machine_30",
      "machine_30_gentle",
      "machine_30_very_gentle",
      "hand_wash",
      "do_not_wash"
    ],
    bleaching: [
      "any_bleach",
      "non_chlorine_only",
      "do_not_bleach"
    ],
    tumble_drying: [
      "normal_temperature",
      "low_temperature",
      "do_not_tumble_dry"
    ],
    ironing: [
      "high",
      "medium",
      "low",
      "do_not_iron"
    ],
    professional_cleaning: [
      "dry_clean_p",
      "dry_clean_p_gentle",
      "dry_clean_f",
      "dry_clean_f_gentle",
      "do_not_dry_clean",
      "wet_clean",
      "wet_clean_gentle",
      "wet_clean_very_gentle",
      "do_not_wet_clean"
    ]
  }.freeze

  def change
    change_table :products, bulk: true do |t|
      t.string :collection
      t.string :country_of_origin
      t.text :care_instructions

      t.check_constraint "country_of_origin ~ '^[A-Z]{2}$'", name: "products_country_of_origin_check"

      CARE_SYMBOLS.each do |column, values|
        t.string column
        t.check_constraint "#{column} IN (#{values.map { "'#{it}'" }.join(', ')})", name: "products_#{column}_check"
      end
    end
  end
end
