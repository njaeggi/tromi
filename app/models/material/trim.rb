# frozen_string_literal: true

class Material::Trim < Material
  self.quantity_unit = :piece

  validates :composition, absence: true
end
