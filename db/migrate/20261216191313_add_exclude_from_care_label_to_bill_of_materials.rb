# frozen_string_literal: true

class AddExcludeFromCareLabelToBillOfMaterials < ActiveRecord::Migration[8.1]
  def change
    add_column :bill_of_materials, :exclude_from_care_label, :boolean, default: false, null: false
  end
end
