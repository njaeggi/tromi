# frozen_string_literal: true

class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :sku, null: false, index: { unique: true }

      t.timestamps
    end

    create_table :bill_of_materials do |t|
      t.references :product, null: false, foreign_key: true, index: false
      t.references :material, null: false, foreign_key: true

      t.decimal :quantity, precision: 10, scale: 2, null: false

      t.timestamps
    end

    add_index :bill_of_materials, [:product_id, :material_id], unique: true
  end
end
