# frozen_string_literal: true

module PdfHelper
  def text_with_position
    inspector = PDF::Inspector::Text.analyze(rendered_pdf)

    inspector.positions.zip(inspector.show_text).map { |position, text| position.map(&:round) + [text] }
  end

  def pdf_text = PDF::Inspector::Text.analyze(rendered_pdf).strings.join("\n")

  def page_count = PDF::Inspector::Page.analyze(rendered_pdf).pages.size

  def page_size_in_mm(page = 1)
    PDF::Inspector::Page.analyze(rendered_pdf).pages[page - 1][:size].map { to_mm(it) }
  end

  def to_mm(points) = (points / 72 * 25.4).round(1)

  private

  def rendered_pdf = pdf.respond_to?(:render) ? pdf.render : pdf
end

RSpec.configure do |config|
  config.include PdfHelper, file_path: %r{spec/(pdfs|requests)/}
end
