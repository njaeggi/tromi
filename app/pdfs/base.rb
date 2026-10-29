# frozen_string_literal: true

class Pdfs::Base
  include Prawn::View

  PAGE_MARGIN = 36
  # Largest page size allowed by PDF without page breaks
  MAX_PAGE_HEIGHT = 14_400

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

  def height
    top = y
    pdf_template
    top - y
  end

  def text(string, split_words: false, **)
    string = printable(string)
    string = split_string(string) if split_words
    document.text(string, **)
  end

  def text_box(string, **) = document.text_box(printable(string), **)
  def draw_text(string, **) = document.draw_text(printable(string), **)

  private

  # This just copies behviour of lazy translations of rails so that
  # translation keys starting with "." are scoped to the class
  def t(key, **)
    key = "#{self.class.name.underscore.tr('/', '.')}#{key}" if key.start_with?(".")
    I18n.t(key, **)
  end

  # The built-in PDF fonts only support Windows-1252
  # Any other character will be replaced to prevent issues
  # during pdf generation
  def printable(string)
    string.to_s.encode("Windows-1252", undef: :replace, invalid: :replace, replace: "?").encode("UTF-8")
  end

  def split_string(string) = string.split.join("\n")

  def document_options = { page_size: "A4", margin: PAGE_MARGIN }
end
