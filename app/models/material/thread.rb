# frozen_string_literal: true

class Material::Thread < Material
  UNITS = { 
    quantity: :spool, 
    weight: :tex 
  }.freeze

  validates :weight, :composition, presence: true
  validates :width, absence: true
end
