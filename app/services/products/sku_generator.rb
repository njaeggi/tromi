# frozen_string_literal: true

class Products::SkuGenerator
  PLACEHOLDER_PATTERN = /\{(\w+)\}/

  PLACEHOLDERS = {
    sku_number: ->(product) { product.sku_number },
    main_material: lambda { |product|
      product.bill_of_materials.reject(&:marked_for_destruction?).min_by(&:position)&.material&.sku
    },
    brand_name: ->(_product) { Setting.instance.brand_name },
    brand_code: ->(_product) { Setting.instance.brand_code },
    line: ->(product) { product.line },
    collection_code: ->(product) { product.collection&.code }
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
