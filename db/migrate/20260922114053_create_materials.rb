# frozen_string_literal: true

class CreateMaterials < ActiveRecord::Migration[8.1]
  def change
    create_table :materials do |t|
      t.string :type, null: false, index: true

      t.string :name, null: false
      t.string :sku, null: false, index: { unique: true }

      t.decimal :quantity, precision: 10, scale: 2, null: false, default: 0.0
      t.decimal :unit_cost, precision: 10, scale: 2, null: false

      t.decimal :width, precision: 6, scale: 2
      t.integer :weight
      t.string  :composition

      t.timestamps
    end
  end
end
