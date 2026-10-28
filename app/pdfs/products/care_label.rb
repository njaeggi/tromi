# frozen_string_literal: true

class Pdfs::Products::CareLabel < Pdfs::Base
  LABEL_WIDTH = 40.mm
  LABEL_MARGIN = 2.mm
  LABEL_HEIGHT = 200.mm

  def initialize(product)
    @product = product
  end

  def pdf_template; end

  private

  def document_options = { page_size: [LABEL_WIDTH, LABEL_HEIGHT], margin: LABEL_MARGIN }
end
