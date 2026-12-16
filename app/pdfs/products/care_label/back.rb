# frozen_string_literal: true

class Pdfs::Products::CareLabel::Back < Pdfs::Base
  FONT = "Helvetica"
  FONT_SIZE = 6

  MIN_HEIGHT = Pdfs::Products::CareLabel::Front::MIN_HEIGHT
  SECTION_GAP = 4.mm

  NAME_COLUMN_WIDTH = 14.mm
  ROW_GAP = 1.mm
  ANIMAL_ORIGIN_MARK = "*"

  DIVIDER_THICKNESS = 1

  def initialize(document, product)
    @document = document
    @product = product
  end

  def pdf_template
    font(FONT, size: FONT_SIZE) do
      bounding_box([0, cursor], width: bounds.width) do
        draw_composition_section
        draw_divider
        draw_care_instructions_section

        # Draw whitespace if content does not reach MIN_HEIGHT
        move_down MIN_HEIGHT - bounds.height if bounds.height < MIN_HEIGHT
      end
    end
  end

  private

  def draw_composition_section
    bill_of_materials.each_with_index do |bill_of_material, index|
      move_down ROW_GAP unless index.zero?
      draw_material(bill_of_material)
    end

    return unless bill_of_materials.any?(&:material_animal_origin?)

    move_down SECTION_GAP
    draw_animal_origin_notice
  end

  def draw_animal_origin_notice
    text "#{ANIMAL_ORIGIN_MARK} #{t('.animal_origin_notice').upcase}"
  end

  def draw_divider
    move_down SECTION_GAP
    line_width DIVIDER_THICKNESS
    stroke_horizontal_rule
    move_down SECTION_GAP
  end

  def draw_care_instructions_section
    return if @product.care_instructions.blank?

    text @product.care_instructions.lines(chomp: true).join("\n").upcase, style: :bold,
                                                                          character_spacing: 0.5,
                                                                          leading: 2,
                                                                          align: :center
  end

  def draw_material(bill_of_material)
    name_bottom = column(0, NAME_COLUMN_WIDTH) do
      text name_on_care_label(bill_of_material), style: :bold, character_spacing: 0.5
    end

    composition_bottom = column(NAME_COLUMN_WIDTH, bounds.width - NAME_COLUMN_WIDTH) do
      text bill_of_material.material_composition.upcase, align: :right
    end

    # Both columns can wrap onto multiple lines, the next row starts below the taller one.
    document.y = [name_bottom, composition_bottom].min
  end

  # Draws a column at the current height and returns where it ended.
  def column(left, width, &)
    bottom = nil

    float do
      bounding_box([left, cursor], width:, &)
      bottom = y
    end

    bottom
  end

  def name_on_care_label(bill_of_material)
    name = (bill_of_material.care_label_name || bill_of_material.material_name).upcase
    bill_of_material.material_animal_origin? ? "#{name}#{ANIMAL_ORIGIN_MARK}" : name
  end

  def bill_of_materials
    @product.bill_of_materials.select { !it.exclude_from_care_label? && it.material_composition.present? }
  end
end
