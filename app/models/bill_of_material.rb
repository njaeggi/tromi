# frozen_string_literal: true

class BillOfMaterial < ApplicationRecord
  belongs_to :product
  belongs_to :material

  validates :quantity, numericality: { greater_than: 0 }
  validates :position, numericality: { greater_than_or_equal_to: 0 }
  validates :material_id, uniqueness: { scope: :product_id }

  delegate :name, :sku, :composition, :unit_cost, :quantity_unit, to: :material

  def cost = quantity * unit_cost
end
