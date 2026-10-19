# frozen_string_literal: true

class Product < ApplicationRecord
  has_many :bill_of_materials, -> { order(:position) }, inverse_of: :product,
                                                        dependent: :destroy
  has_many :materials, through: :bill_of_materials

  accepts_nested_attributes_for :bill_of_materials,
                                reject_if: ->(attributes) { attributes[:id].blank? && attributes[:material_id].blank? },
                                allow_destroy: true

  attr_readonly :sku_number

  with_options on: :create, if: -> { Setting.instance.product_sku_pattern } do
    before_validation :generate_sku
    validates :sku_number, presence: true
  end

  validates :name, :sku, presence: true
  validates :sku, :sku_number, uniqueness: true, allow_nil: true
  validates :sku_number, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
  validate :unique_materials

  def to_s = "#{name} (#{sku})"

  def material_cost = bill_of_materials.sum(&:cost)

  private

  def generate_sku
    return unless sku_number

    self.sku = Products::SkuGenerator.new(product: self).generate
  end

  def unique_materials
    material_ids = bill_of_materials.target.reject(&:marked_for_destruction?).map(&:material_id)

    errors.add(:base, :duplicate_material) if material_ids.uniq.size != material_ids.size
  end
end
