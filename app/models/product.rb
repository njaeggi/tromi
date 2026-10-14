# frozen_string_literal: true

class Product < ApplicationRecord
  has_many :bill_of_materials, -> { order(:position) }, inverse_of: :product,
                                                        dependent: :destroy
  has_many :materials, through: :bill_of_materials

  accepts_nested_attributes_for :bill_of_materials,
                                reject_if: ->(attributes) { attributes[:id].blank? && attributes[:material_id].blank? },
                                allow_destroy: true

  validates :name, :sku, presence: true
  validates :sku, uniqueness: true
  validate :unique_materials

  def to_s = "#{name} (#{sku})"

  def material_cost = bill_of_materials.sum(&:cost)

  private

  def unique_materials
    material_ids = bill_of_materials.target.reject(&:marked_for_destruction?).map(&:material_id)

    errors.add(:base, :duplicate_material) if material_ids.uniq.size != material_ids.size
  end
end
