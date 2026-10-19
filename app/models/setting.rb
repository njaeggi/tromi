# frozen_string_literal: true

class Setting < ApplicationRecord
  # Blank settings should be nil and not empty strings
  # A setting is either defined or not present
  normalizes(*attribute_names.select { type_for_attribute(it).type == :string }, with: lambda { |value|
    value.presence
  })

  validate :product_sku_pattern_placeholders, if: :product_sku_pattern

  def self.instance = take || create_or_find_by!({})

  private

  def product_sku_pattern_placeholders
    unknown_placeholders = Products::SkuGenerator.placeholders_in(product_sku_pattern) -
                           Products::SkuGenerator::PLACEHOLDERS.keys
    return if unknown_placeholders.empty?

    errors.add(:product_sku_pattern, :invalid_placeholders,
               placeholders: unknown_placeholders.map { "{#{it}}" }.join(", "))
  end
end
