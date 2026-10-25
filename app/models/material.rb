# frozen_string_literal: true

class Material < ApplicationRecord
  TYPES = [
    "Material::Button",
    "Material::Fabric",
    "Material::Ribbon",
    "Material::Trim"
  ].freeze
  UNITS = {}.freeze

  has_many :quantity_logs, class_name: "Material::QuantityLog",
                           inverse_of: :material,
                           dependent: :restrict_with_error
  has_many :bill_of_materials, dependent: :restrict_with_error
  has_many :products, through: :bill_of_materials

  normalizes :country_of_origin, with: -> { it.presence }

  attr_readonly :unit_cost

  validates :name, :sku, :type, presence: true
  validates :sku, uniqueness: true
  validates :quantity, :unit_cost, numericality: { greater_than_or_equal_to: 0 }
  validates :country_of_origin, inclusion: { in: ISO3166::Country.codes }, allow_nil: true
  validates :moq, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  def self.unit(attribute) = self::UNITS[attribute]

  def self.stock_value = sum("quantity * unit_cost").to_d

  def to_s = "#{name} (#{sku})"

  def deduct(quantity, user:)
    with_lock do
      quantity_logs.create(quantity:, user:).tap do |log|
        update!(quantity: self.quantity - log.quantity) if log.persisted?
      end
    end
  end
end
