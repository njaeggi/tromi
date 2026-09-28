# frozen_string_literal: true

class Pdfs::Materials::QrCodes < Pdfs::Base
  COLUMNS = 3
  ROWS = 4
  LABEL_PADDING = 16
  QR_CODE_SIZE = 120
  TEXT_GAP = 16

  def initialize(materials, &url_for)
    @materials = materials
    @url_for = url_for
  end

  def pdf_template
    define_grid(columns: COLUMNS, rows: ROWS, gutter: 0)

    @materials.each_slice(COLUMNS * ROWS).with_index do |page_materials, page|
      # do not start a new page for the first slice
      start_new_page if page.positive?

      page_materials.each_with_index do |material, index|
        grid(index / COLUMNS, index % COLUMNS).bounding_box do
          draw_qr_label_box(material)
        end
      end
    end
  end

  private

  def draw_qr_label_box(material)
    draw_cut_lines

    indent(LABEL_PADDING, LABEL_PADDING) do
      move_down LABEL_PADDING
      draw_qr_code(@url_for.call(material))

      move_down TEXT_GAP
      draw_material_name(material)

      move_down TEXT_GAP
      draw_material_sku(material)
    end
  end

  def draw_cut_lines
    stroke_color "CCCCCC"
    dash(2)
    stroke_bounds
    undash
  end

  def draw_qr_code(url)
    document.print_qr_code(url, extent: QR_CODE_SIZE, margin: 0, stroke: false, align: :center)
  end

  def draw_material_name(material)
    text_box material.name, at: [0, cursor],
                            width: bounds.width,
                            height: 28,
                            size: 10,
                            style: :bold,
                            align: :center,
                            overflow: :shrink_to_fit,
                            min_font_size: 7
  end

  def draw_material_sku(material)
    text_box material.sku, at: [0, cursor],
                           width: bounds.width,
                           height: 12,
                           size: 9,
                           align: :center,
                           overflow: :shrink_to_fit
  end
end
