# frozen_string_literal: true

class Material < ApplicationRecord
  TYPES = [
    "Material::Fabric",
    "Material::Ribbon",
    "Material::Thread",
    "Material::Trim"
  ].freeze

  validates :name, :sku, :type, presence: true
  validates :sku, uniqueness: true
  validates :quantity, :unit_cost, numericality: { greater_than_or_equal_to: 0 }
end
