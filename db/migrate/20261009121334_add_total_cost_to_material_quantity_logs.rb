# frozen_string_literal: true

class AddTotalCostToMaterialQuantityLogs < ActiveRecord::Migration[8.1]
  def change
    add_column :material_quantity_logs, :total_cost, :decimal, precision: 10, scale: 2, null: false, default: 0.0
  end
end
