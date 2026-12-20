# frozen_string_literal: true

class AddNameToUsers < ActiveRecord::Migration[8.1]
  def change
    # The defaults backfill existing users with a placeholder and are removed right after
    change_table :users, bulk: true do |t|
      t.string :first_name, null: false, default: "Please"
      t.string :last_name, null: false, default: "Change"
    end

    change_table :users, bulk: true do |t|
      t.change_default :first_name, from: "Please", to: nil
      t.change_default :last_name, from: "Change", to: nil
    end
  end
end
