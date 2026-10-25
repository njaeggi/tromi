# frozen_string_literal: true

class Material::Ribbon < Material
  self.quantity_unit = :meter
  self.specifications = { width: :centimeter }

  validates :composition, presence: true
  validates :width, presence: true, numericality: { greater_than: 0, allow_nil: true }
end
