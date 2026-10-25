# frozen_string_literal: true

class Material::Fabric < Material
  self.quantity_unit = :meter
  self.specifications = { width: :centimeter, weight: :gsm }

  validates :composition, presence: true
  validates :width, :weight, presence: true, numericality: { greater_than: 0, allow_nil: true }
end
