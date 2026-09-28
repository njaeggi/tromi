# frozen_string_literal: true

class Material::QuantityLog < ApplicationRecord
  belongs_to :material
  belongs_to :user

  validates :quantity, numericality: { greater_than: 0 }
  validate :quantity_in_stock, if: :quantity?

  COST_SQL = Arel.sql("SUM(material_quantity_logs.quantity * materials.unit_cost)")

  scope :in_period, ->(from, to) { where(created_at: from..to) }

  def self.total_cost = joins(:material).pick(COST_SQL).to_d

  private

  def quantity_in_stock
    return if quantity <= material.quantity

    errors.add(:quantity, :not_enough_stock)
  end
end
