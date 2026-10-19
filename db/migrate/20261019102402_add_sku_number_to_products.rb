# frozen_string_literal: true

class AddSkuNumberToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :sku_number, :integer
    add_index :products, :sku_number, unique: true
  end
end
