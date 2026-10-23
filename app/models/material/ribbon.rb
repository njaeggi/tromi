# frozen_string_literal: true

class Material::Ribbon < Material
  UNITS = { 
    quantity: :meter, 
    width: :centimeter 
  }.freeze

  validates :width, :composition, presence: true
  validates :weight, absence: true
end
