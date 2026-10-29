# frozen_string_literal: true

class Product < ApplicationRecord
  LINE_VALUES = ["M", "W", "U", "K", "A"].freeze
  SIZES = ["XXS", "XS", "S", "M", "L", "XL", "XXL"].freeze

  enum :line, LINE_VALUES.index_by(&:itself), prefix: true, validate: { allow_nil: true }

  belongs_to :collection, counter_cache: true

  has_many :bill_of_materials, -> { order(:position) }, inverse_of: :product,
                                                        dependent: :delete_all
  has_many :materials, through: :bill_of_materials

  accepts_nested_attributes_for :bill_of_materials,
                                reject_if: ->(attributes) { attributes[:id].blank? && attributes[:material_id].blank? },
                                allow_destroy: true

  normalizes :manufacturing_country, with: -> { it.presence }

  attr_readonly :sku_number, :collection_id

  with_options on: :create, if: -> { Setting.instance.product_sku_pattern } do
    before_validation :generate_sku
    validates :sku_number, presence: true
  end

  validates :name, :sku, :line, :manufacturing_country, presence: true
  validates :manufacturing_country, inclusion: { in: ISO3166::Country.codes }, allow_nil: true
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
