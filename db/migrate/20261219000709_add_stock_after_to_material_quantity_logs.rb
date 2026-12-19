# frozen_string_literal: true

class AddStockAfterToMaterialQuantityLogs < ActiveRecord::Migration[8.1]
  def change
    add_column :material_quantity_logs, :stock_after, :decimal, precision: 10, scale: 2
  end
end
