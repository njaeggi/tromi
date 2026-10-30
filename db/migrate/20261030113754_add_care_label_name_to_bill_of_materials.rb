# frozen_string_literal: true

class AddCareLabelNameToBillOfMaterials < ActiveRecord::Migration[8.1]
  def change
    add_column :bill_of_materials, :care_label_name, :string
  end
end
