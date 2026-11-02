# frozen_string_literal: true

class AddAnimalOriginToMaterials < ActiveRecord::Migration[8.1]
  def change
    add_column :materials, :animal_origin, :boolean, default: false, null: false
  end
end
