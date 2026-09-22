class Material < ApplicationRecord
  validates :name, :sku, :type, presence: true
  validates :sku, uniqueness: true
  validates :quantity, numericality: { greater_than_or_equal_to: 0 }
end
