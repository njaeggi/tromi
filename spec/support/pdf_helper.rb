# frozen_string_literal: true

module PdfHelper
  class RotationInspector < PDF::Inspector
    attr_reader :matrices

    def initialize
      super
      @matrices = []
    end

    def concatenate_matrix(*values) = @matrices << values
  end

  def text_with_position
    inspector = PDF::Inspector::Text.analyze(rendered_pdf)

    inspector.positions.zip(inspector.show_text).map { |position, text| position.map(&:round) + [text] }
  end

  # Checking rotated text or rotated positions gets quite weird and complicated
  # I haven't found a way to properly check it because there is either some
  # random space characters in the expectation strings due to letter spacing being
  # off
  #
  # I decided to just check the center of a section and check the rotation
  # As long as the rotation from prawn doesn't break, this works just as good
  def rotations
    RotationInspector.analyze(rendered_pdf).matrices.each_slice(2).map do |(*, x, y), (a, b, *)|
      [(Math.atan2(b, a) * 180 / Math::PI).round, (x / 2).round, (y / 2).round]
    end
  end

  def pdf_text = PDF::Inspector::Text.analyze(rendered_pdf).strings.join("\n")

  def page_count = PDF::Inspector::Page.analyze(rendered_pdf).pages.size

  def image_count = PDF::Reader.new(StringIO.new(rendered_pdf)).pages.sum { it.xobjects.size }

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
