# frozen_string_literal: true

class Material::Trim < Material
  UNITS = { quantity: :piece }.freeze

  validates :width, :weight, :composition, absence: true
end
