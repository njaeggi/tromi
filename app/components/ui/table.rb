# frozen_string_literal: true

class Components::Ui::Table < Components::Base
  TABLE_CLASSES = "w-full border-separate border-spacing-0 text-left text-xs sm:text-sm"
  HEADER_CELL_CLASSES = "whitespace-nowrap border-b border-border px-3 py-2.5 text-xs font-medium uppercase " \
                        "tracking-wider text-muted sm:px-5"

  EMPTY_ROW_CLASSES = "px-5 py-16 text-center"
  EMPTY_ROW_ICON_CLASSES = "mx-auto mb-3 grid size-10 place-items-center rounded-full bg-background text-muted"

  def initialize(records, table_headers: [])
    @records = records
    @table_headers = table_headers
  end

  def view_template(&)
    div(class: "rounded-corner w-full overflow-x-auto") do
      table(class: TABLE_CLASSES) do
        render_head
        render_body(&)
      end
    end
  end

  def row(href: nil, **html_options, &)
    render Row.new(href:, **html_options), &
  end

  private

  def render_head
    thead(class: "bg-background/60") do
      tr do
        @table_headers.each do |header|
          header ? th(class: HEADER_CELL_CLASSES) { t(header) } : th(class: [HEADER_CELL_CLASSES, "w-px"])
        end
      end
    end
  end

  def render_body(&)
    tbody do
      if @records.any?
        @records.each { |record| yield(record, self) }
      else
        render_empty_row
      end
    end
  end

  def render_empty_row
    tr do
      td(colspan: column_count, class: EMPTY_ROW_CLASSES) do
        div(class: EMPTY_ROW_ICON_CLASSES) do
          span(class: "size-5") { render PhlexIcons::Icon.new("inbox") }
        end
        p(class: "text-sm text-muted") { t(".empty") }
      end
    end
  end

  def column_count
    @table_headers.size
  end
end
