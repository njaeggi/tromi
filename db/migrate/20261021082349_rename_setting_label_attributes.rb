# frozen_string_literal: true

class RenameSettingLabelAttributes < ActiveRecord::Migration[8.1]
  def change
    rename_column :settings, :brand_name, :brand_name
    rename_column :settings, :brand_code, :brand_code
  end
end
