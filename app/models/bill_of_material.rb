# frozen_string_literal: true

class BillOfMaterial < ApplicationRecord
  belongs_to :product
  belongs_to :material

  validates :quantity, numericality: { greater_than: 0 }
  validates :position, numericality: { greater_than_or_equal_to: 0 }
  validates :material_id, uniqueness: { scope: :product_id }

  def cost = quantity * material.unit_cost
end
