# frozen_string_literal: true

class Setting < ApplicationRecord
  # I will currently limit this to 16, it works for my usecase
  # The care label feature is pretty specific for my usecase anyways because there is
  # no cusomization option for the layout. Maybe I will add that someday
  # or change this limit because the legal info will be used for something else.
  # For now this is the simplest solution to make sure that nothing breaks :)
  LEGAL_INFORMATION_MAX_LENGTH = 16

  has_one_attached :brand_logo do |attachable|
    # Prawn does not seem to get along with interlacing well, since
    # prawn is the owner of the house, interlacing gets kicked out
    attachable.variant :pdf, format: :png, saver: { interlace: false }
  end
  # Blank settings should be nil and not empty strings
  # A setting is either defined or not present
  normalizes(*attribute_names.select { type_for_attribute(it).type == :string }, with: lambda { |value|
    value.presence
  })

  validates :brand_email, format: { with: URI::MailTo::EMAIL_REGEXP, allow_nil: true }
  validates :brand_legal_name, :brand_email, length: { maximum: LEGAL_INFORMATION_MAX_LENGTH }
  validate :product_sku_pattern_placeholders, if: :product_sku_pattern
  validates :brand_logo, content_type: -> { Rails.configuration.x.uploads.image_content_types },
                         size: { less_than_or_equal_to: -> { Rails.configuration.x.uploads.image_max_size } }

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
