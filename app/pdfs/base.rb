# frozen_string_literal: true

class Pdfs::Base
  include Prawn::View

  PAGE_MARGIN = 36

  def render
    @render ||= begin
      pdf_template
      document.render
    end
  end

  def pdf_template
    raise NotImplementedError, "#{self.class.name} must implement #pdf_template"
  end

  def document
    @document ||= Prawn::Document.new(**document_options)
  end

  def text(string, **) = document.text(printable(string), **)
  def text_box(string, **) = document.text_box(printable(string), **)
  def draw_text(string, **) = document.draw_text(printable(string), **)

  private

  def document_options = { page_size: "A4", margin: PAGE_MARGIN }

  # The built-in PDF fonts only support Windows-1252
  # Any other character will be replaced to prevent issues
  # during pdf generation
  def printable(string)
    string.to_s.encode("Windows-1252", undef: :replace, invalid: :replace, replace: "?").encode("UTF-8")
  end
end
