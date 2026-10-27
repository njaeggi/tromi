# frozen_string_literal: true

class RemoveCareSymbolsFromProduct < ActiveRecord::Migration[8.1]
  def change
    change_table :products, bulk: true do |t|
      t.remove_check_constraint "washing IN ('machine_95', 'machine_70', 'machine_60', 'machine_60_gentle', " \
                                "'machine_50', 'machine_50_gentle', 'machine_40', 'machine_40_gentle', " \
                                "'machine_40_very_gentle', 'machine_30', 'machine_30_gentle', " \
                                "'machine_30_very_gentle', 'hand_wash', 'do_not_wash')",
                                name: "products_washing_check"
      t.remove_check_constraint "bleaching IN ('any_bleach', 'non_chlorine_only', 'do_not_bleach')",
                                name: "products_bleaching_check"
      t.remove_check_constraint "tumble_drying IN ('normal_temperature', 'low_temperature', 'do_not_tumble_dry')",
                                name: "products_tumble_drying_check"
      t.remove_check_constraint "ironing IN ('high', 'medium', 'low', 'do_not_iron')",
                                name: "products_ironing_check"
      t.remove_check_constraint "professional_cleaning IN ('dry_clean_p', 'dry_clean_p_gentle', 'dry_clean_f', " \
                                "'dry_clean_f_gentle', 'do_not_dry_clean', 'wet_clean', 'wet_clean_gentle', " \
                                "'wet_clean_very_gentle', 'do_not_wet_clean')",
                                name: "products_professional_cleaning_check"

      t.remove :washing, :bleaching, :tumble_drying, :ironing, :professional_cleaning, type: :string
    end
  end
end
