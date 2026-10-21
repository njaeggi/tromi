# frozen_string_literal: true

class AddLineToProducts < ActiveRecord::Migration[8.1]
  def change
    change_table :products, bulk: true do |t|
      t.string :line, null: false # rubocop:disable Rails/NotNullColumn
      t.check_constraint "line IN ('M', 'W', 'U', 'K', 'A')", name: "products_line_check"
    end
  end
end
