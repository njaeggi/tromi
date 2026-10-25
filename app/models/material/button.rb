# frozen_string_literal: true

class Material::Button < Material
  self.quantity_unit = :piece
  self.specifications = { size: :ligne }

  validates :composition, presence: true
  validates :size, presence: true, numericality: { greater_than: 0, allow_nil: true }
end
