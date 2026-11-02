# frozen_string_literal: true

class Pdfs::Products::CareLabel::Front < Pdfs::Base
  include CountryHelper

  FONT = "Times-Roman"

  MIN_HEIGHT = 80.mm
  BRAND_SECTION_HEIGHT = 25.mm
  GARMENT_SECTION_HEIGHT = 18.mm
  LEGAL_SECTION_HEIGHT = 12.mm

  ELEMENT_GAP = 3.mm
  LOGO_MAX_HEIGHT = 12.mm

  DIVIDER_WIDTH = 12.mm
  DIVIDER_THICKNESS = 1

  def initialize(document, product, size:, height: MIN_HEIGHT)
    @document = document
    @product = product
    @height = [height, MIN_HEIGHT].max
    @size = size
  end

  def pdf_template
    font(FONT) do
      bounding_box([0, cursor], width: bounds.width, height: @height) do
        move_down (@height - LEGAL_SECTION_HEIGHT - GARMENT_SECTION_HEIGHT - BRAND_SECTION_HEIGHT) / 2
        draw_brand_section
        move_cursor_to LEGAL_SECTION_HEIGHT + GARMENT_SECTION_HEIGHT
        draw_product_information_section
        draw_legal_section if setting.brand_legal_name && setting.brand_email
      end
    end
  end

  private

  def draw_brand_section
    draw_logo
    draw_divider
    draw_collection
  end

  def draw_product_information_section
    draw_size
    move_down ELEMENT_GAP
    draw_manufacturing_country
    move_down ELEMENT_GAP
    draw_sku
  end

  def draw_legal_section
    move_down ELEMENT_GAP
    line_width DIVIDER_THICKNESS
    stroke_horizontal_rule
    move_down ELEMENT_GAP

    draw_legal_information
  end

  def draw_logo
    logo = setting.brand_logo
    return unless logo.attached?

    image StringIO.new(logo.variant(:pdf).processed.download), fit: [bounds.width, LOGO_MAX_HEIGHT], position: :center
  end

  def draw_divider
    move_down ELEMENT_GAP

    left = (bounds.width - DIVIDER_WIDTH) / 2
    line_width DIVIDER_THICKNESS
    stroke_horizontal_line left, left + DIVIDER_WIDTH

    move_down ELEMENT_GAP
  end

  def draw_collection
    if collection.edition.present?
      text collection.edition.upcase, size: 9,
                                      style: :bold,
                                      character_spacing: 2,
                                      align: :center
      move_down 1.mm
    end

    text "“#{collection.name.upcase}”", size: 7,
                                        style: :italic,
                                        character_spacing: 1,
                                        align: :center,
                                        split_words: true
  end

  def draw_size
    text t(".size", size: @size).upcase, size: 9,
                                         style: :bold,
                                         character_spacing: 3,
                                         align: :center
  end

  def draw_manufacturing_country
    text t(".made_in").upcase, size: 7,
                               character_spacing: 1,
                               align: :center

    text country_name(@product.manufacturing_country).upcase, size: 7,
                                                              character_spacing: 1,
                                                              align: :center
  end

  def draw_sku
    text @product.sku.upcase, size: 7,
                              character_spacing: 0.5,
                              align: :center
  end

  def draw_legal_information
    text setting.brand_legal_name.upcase, size: 6,
                                          character_spacing: 0.5,
                                          align: :center

    text setting.brand_email, size: 6,
                              character_spacing: 0.5,
                              align: :center
  end

  def collection = @product.collection

  def setting = @setting ||= Setting.instance
end
