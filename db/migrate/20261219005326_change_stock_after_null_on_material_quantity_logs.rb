# frozen_string_literal: true

class ChangeStockAfterNullOnMaterialQuantityLogs < ActiveRecord::Migration[8.1]
  def change
    change_column_null :material_quantity_logs, :stock_after, false
  end
end
