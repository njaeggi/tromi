# frozen_string_literal: true

class BillOfMaterial < ApplicationRecord
  CARE_LABEL_NAME_MAX_LENGTH = 26

  belongs_to :product
  belongs_to :material

  normalizes :care_label_name, with: -> { it.presence }

  validates :quantity, numericality: { greater_than: 0 }
  validates :position, numericality: { greater_than_or_equal_to: 0 }
  validates :material_id, uniqueness: { scope: :product_id }
  validates :care_label_name, length: { maximum: CARE_LABEL_NAME_MAX_LENGTH }

  delegate :name, :composition, :animal_origin?, :unit_cost, :quantity_unit, to: :material, prefix: true

  def cost = quantity * material_unit_cost
end
