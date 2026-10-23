# frozen_string_literal: true

class Material::Fabric < Material
  UNITS = { 
    quantity: :meter, 
    width: :centimeter, 
    weight: :gsm 
  }.freeze

  validates :composition, presence: true
  validates :width, :weight, numericality: { greater_than: 0 }
end
