# frozen_string_literal: true

class Material::QuantityLog < ApplicationRecord
  belongs_to :material
  belongs_to :user

  validates :quantity, numericality: { greater_than: 0 }
  validate :quantity_in_stock, if: :quantity?

  before_validation :calculate_total_cost, :calculate_stock_after, on: :create

  scope :in_period, ->(dates) { where(created_at: dates.begin.beginning_of_day..dates.end.end_of_day) }

  def stock_before = stock_after + quantity

  private

  def calculate_total_cost
    self.total_cost = quantity * material.unit_cost if quantity && material
  end

  def calculate_stock_after
    self.stock_after = material.quantity - quantity if quantity && material
  end

  def quantity_in_stock
    return if quantity <= material.quantity

    errors.add(:quantity, :not_enough_stock)
  end
end
