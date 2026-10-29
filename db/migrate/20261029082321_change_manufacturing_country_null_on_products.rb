# frozen_string_literal: true

class ChangeManufacturingCountryNullOnProducts < ActiveRecord::Migration[8.1]
  def change
    change_column_null :products, :manufacturing_country, false
  end
end
