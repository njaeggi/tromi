# frozen_string_literal: true

class Products::SkuGenerator
  PLACEHOLDER_PATTERN = /\{(\w+)\}/

  PLACEHOLDERS = {
    sku_number: ->(product) { product.sku_number }
  }.freeze

  def self.placeholders_in(pattern) = pattern.scan(PLACEHOLDER_PATTERN).flatten.map(&:to_sym)

  def initialize(product:)
    @product = product
  end

  def generate
    pattern.gsub(PLACEHOLDER_PATTERN) do |placeholder|
      PLACEHOLDERS.fetch(placeholder.delete("{}").to_sym).call(@product).to_s
    end
  end

  private

  def pattern = @pattern || Setting.instance.product_sku_pattern
end
