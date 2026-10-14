# frozen_string_literal: true

class AddPositionToBillOfMaterials < ActiveRecord::Migration[8.1]
  def change
    add_column :bill_of_materials, :position, :integer, null: false, default: 0
    add_index :bill_of_materials, [:product_id, :position]
  end
end
