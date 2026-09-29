# frozen_string_literal: true

class Product < ApplicationRecord
  has_many :bill_of_materials, inverse_of: :product, dependent: :destroy
  has_many :materials, through: :bill_of_materials

  validates :name, :sku, presence: true
  validates :sku, uniqueness: true

  def material_cost = bill_of_materials.sum(&:cost)
end
