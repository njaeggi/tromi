# frozen_string_literal: true

class Material < ApplicationRecord
  TYPES = [
    "Material::Button",
    "Material::Fabric",
    "Material::Ribbon",
    "Material::Trim"
  ].freeze
  SPECIFICATION_ATTRIBUTES = [:width, :weight, :size].freeze

  # Each type declares the units of its quantity and the specification attributes it uses
  class_attribute :quantity_unit, instance_writer: false
  class_attribute :specifications, default: {}, instance_writer: false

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
  validate :unspecified_attributes_absence

  def self.total_stock_value = sum("quantity * unit_cost").to_d

  def stock_value = quantity * unit_cost

  def to_s = "#{name} (#{sku})"

  def deduct(quantity, user:)
    with_lock do
      quantity_logs.create(quantity:, user:).tap do |log|
        update!(quantity: self.quantity - log.quantity) if log.persisted?
      end
    end
  end

  private

  # Every non specified specification attribute on a model type gets
  # checked for absence true
  def unspecified_attributes_absence
    (SPECIFICATION_ATTRIBUTES - specifications.keys).each do |attribute|
      errors.add(attribute, :present) if self[attribute].present?
    end
  end
end
