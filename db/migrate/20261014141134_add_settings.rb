# frozen_string_literal: true

class AddSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :settings do |t|
      t.string :brand_name
      t.string :brand_code
      t.string :product_sku_pattern

      t.timestamps
    end

    # There is only one setting entry
    add_index :settings, "(true)", unique: true, name: "index_settings_singleton"
  end
end
