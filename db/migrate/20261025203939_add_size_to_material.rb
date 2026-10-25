# frozen_string_literal: true

class AddSizeToMaterial < ActiveRecord::Migration[8.1]
  def change
    change_table :materials, bulk: true do |t|
      t.integer :size

      t.check_constraint "size > 0", name: "materials_size_check"
    end
  end
end
