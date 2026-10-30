# frozen_string_literal: true

class Pdfs::Products::CareLabel < Pdfs::Base
  LABEL_WIDTH = 40.mm
  LABEL_MARGIN = 4.mm
  SEAM_ALLOWANCE = 30.mm

  FOLD_GAP = 20.mm

  def initialize(product, size:, front_orientation:, back_orientation:)
    @product = product
    @size = size
    @front_orientation = front_orientation
    @back_orientation = back_orientation
  end

  def pdf_template
    draw_section(@back_orientation) do
      Back.new(document, @product).pdf_template
    end

    move_down FOLD_GAP

    draw_section(@front_orientation) do
      Front.new(document, @product, size: @size, height: back_section_height).pdf_template
    end
  end

  private

  def draw_section(orientation, &)
    return yield if orientation == :normal

    rotate(180, origin: [bounds.width / 2, cursor - (back_section_height / 2)], &)
  end

  def back_section_height
    @back_section_height ||= begin
      document = Prawn::Document.new(page_size: [LABEL_WIDTH, MAX_PAGE_HEIGHT], margin: LABEL_MARGIN)
      Back.new(document, @product).height
    end
  end

  def document_options
    { page_size: [LABEL_WIDTH, care_label_height], margin: [SEAM_ALLOWANCE + LABEL_MARGIN, LABEL_MARGIN] }
  end

  def care_label_height = (back_section_height * 2) + FOLD_GAP + ((SEAM_ALLOWANCE + LABEL_MARGIN) * 2)
end
