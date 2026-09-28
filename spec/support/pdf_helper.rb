# frozen_string_literal: true

module PdfHelper
  def text_with_position
    inspector = PDF::Inspector::Text.analyze(rendered_pdf)

    inspector.positions.zip(inspector.show_text).map { |position, text| position.map(&:round) + [text] }
  end

  def pdf_text = PDF::Inspector::Text.analyze(rendered_pdf).strings.join("\n")

  def page_count = PDF::Inspector::Page.analyze(rendered_pdf).pages.size

  private

  def rendered_pdf = pdf.respond_to?(:render) ? pdf.render : pdf
end

RSpec.configure do |config|
  config.include PdfHelper, file_path: %r{spec/(pdfs|requests)/}
end
