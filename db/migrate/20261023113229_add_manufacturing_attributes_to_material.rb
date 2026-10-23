# frozen_string_literal: true

class AddManufacturingAttributesToMaterial < ActiveRecord::Migration[8.1]
  def change
    change_table :materials, bulk: true do |t|
      t.string :manufacturer
      t.string :supplier
      t.string :supplier_sku
      t.string :country_of_origin
      t.integer :moq

      t.check_constraint "country_of_origin ~ '^[A-Z]{2}$'", name: "materials_country_of_origin_check"
      t.check_constraint "moq > 0", name: "materials_moq_check"
    end
  end
end
