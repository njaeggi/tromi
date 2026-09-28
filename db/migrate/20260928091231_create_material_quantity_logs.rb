# frozen_string_literal: true

class CreateMaterialQuantityLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :material_quantity_logs do |t|
      t.references :material, null: false, foreign_key: true, index: false
      t.references :user, null: false, foreign_key: true

      t.decimal :quantity, precision: 10, scale: 2, null: false

      t.timestamps
    end

    add_index :material_quantity_logs, [:material_id, :created_at]
  end
end
