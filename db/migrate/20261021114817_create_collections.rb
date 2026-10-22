# frozen_string_literal: true

class CreateCollections < ActiveRecord::Migration[8.1]
  def change
    create_table :collections do |t|
      t.string :name, null: false
      t.string :code, null: false, index: { unique: true }
      t.string :edition
      t.integer :products_count, null: false, default: 0
      t.timestamps
    end

    change_table :products, bulk: true do |t|
      t.references :collection, null: false, foreign_key: true # rubocop:disable Rails/NotNullColumn
      t.remove :collection, type: :string
    end
  end
end
