# frozen_string_literal: true

class Pdfs::Products::CareLabel < Pdfs::Base
  LABEL_WIDTH = 40.mm
  LABEL_MARGIN = 4.mm

  FOLD_GAP = 20.mm

  def initialize(product, size:)
    @product = product
    @size = size
  end

  def pdf_template
    Back.new(document, @product).pdf_template
    move_down FOLD_GAP
    Front.new(document, @product, size: @size, height: back_section_height).pdf_template
  end

  private

  def back_section_height
    @back_section_height ||= begin
      document = Prawn::Document.new(page_size: [LABEL_WIDTH, MAX_PAGE_HEIGHT], margin: LABEL_MARGIN)
      Back.new(document, @product).height
    end
  end

  def document_options = { page_size: [LABEL_WIDTH, care_label_height], margin: LABEL_MARGIN }

  def care_label_height = (back_section_height * 2) + FOLD_GAP + (LABEL_MARGIN * 2)
end
