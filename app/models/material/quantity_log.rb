# frozen_string_literal: true

class Material::QuantityLog < ApplicationRecord
  belongs_to :material
  belongs_to :user

  validates :quantity, numericality: { greater_than: 0 }
  validate :quantity_in_stock, if: :quantity?

  private

  def quantity_in_stock
    return if quantity <= material.quantity

    errors.add(:quantity, :not_enough_stock)
  end
end
