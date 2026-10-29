# frozen_string_literal: true

class AddBrandEmailAndBrandLegalNameToSettings < ActiveRecord::Migration[8.1]
  def change
    change_table :settings, bulk: true do |t|
      t.string :brand_email
      t.string :brand_legal_name
    end
  end
end
