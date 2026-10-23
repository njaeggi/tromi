# frozen_string_literal: true

class RenameCountryOfOriginToManufacturingCountry < ActiveRecord::Migration[8.1]
  def change
    rename_column :products, :country_of_origin, :manufacturing_country

    reversible do |direction|
      direction.up do
        execute "ALTER TABLE products RENAME CONSTRAINT products_country_of_origin_check " \
                "TO products_manufacturing_country_check"
      end
      direction.down do
        execute "ALTER TABLE products RENAME CONSTRAINT products_manufacturing_country_check " \
                "TO products_country_of_origin_check"
      end
    end
  end
end
