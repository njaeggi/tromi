# frozen_string_literal: true

class Product < ApplicationRecord
  LINE_VALUES = ["M", "W", "U", "K", "A"].freeze

  WASHING_VALUES = [
    "machine_95",
    "machine_70",
    "machine_60",
    "machine_60_gentle",
    "machine_50",
    "machine_50_gentle",
    "machine_40",
    "machine_40_gentle",
    "machine_40_very_gentle",
    "machine_30",
    "machine_30_gentle",
    "machine_30_very_gentle",
    "hand_wash",
    "do_not_wash"
  ].freeze

  BLEACHING_VALUES = [
    "any_bleach",
    "non_chlorine_only",
    "do_not_bleach"
  ].freeze

  TUMBLE_DRYING_VALUES = [
    "normal_temperature",
    "low_temperature",
    "do_not_tumble_dry"
  ].freeze

  IRONING_VALUES = [
    "high",
    "medium",
    "low",
    "do_not_iron"
  ].freeze

  PROFESSIONAL_CLEANING_VALUES = [
    "dry_clean_p",
    "dry_clean_p_gentle",
    "dry_clean_f",
    "dry_clean_f_gentle",
    "do_not_dry_clean",
    "wet_clean",
    "wet_clean_gentle",
    "wet_clean_very_gentle",
    "do_not_wet_clean"
  ].freeze

  enum :line, LINE_VALUES.index_by(&:itself), prefix: true, validate: { allow_nil: true }
  enum :washing, WASHING_VALUES.index_by(&:itself), prefix: true, validate: { allow_nil: true }
  enum :bleaching, BLEACHING_VALUES.index_by(&:itself), prefix: true, validate: { allow_nil: true }
  enum :tumble_drying, TUMBLE_DRYING_VALUES.index_by(&:itself), prefix: true, validate: { allow_nil: true }
  enum :ironing, IRONING_VALUES.index_by(&:itself), prefix: true, validate: { allow_nil: true }
  enum :professional_cleaning, PROFESSIONAL_CLEANING_VALUES.index_by(&:itself),
       prefix: true,
       validate: { allow_nil: true }

  belongs_to :collection, counter_cache: true

  has_many :bill_of_materials, -> { order(:position) }, inverse_of: :product,
                                                        dependent: :destroy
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

  validates :name, :sku, :line, presence: true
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
