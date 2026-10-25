# frozen_string_literal: true

class Material::Button < Material
  UNITS = {
    quantity: :piece,
    width: :ligne
  }.freeze

  validates :width, presence: true
  validates :weight, absence: true
end
