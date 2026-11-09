# frozen_string_literal: true

class Components::Ui::Table < Components::Base
  include Phlex::Rails::Helpers::TurboFrameTag

  FRAME_ID = "table_frame"

  TABLE_CLASSES = "w-full border-separate border-spacing-0 text-left text-xs sm:text-sm"
  HEADER_CELL_CLASSES = "whitespace-nowrap border-b border-border px-3 py-2.5 text-xs font-medium uppercase " \
                        "tracking-wider text-muted sm:px-5"

  ROW_CLASSES = "group transition-colors not-last:*:border-b *:border-border/60 hover:bg-border/60 " \
                "focus-within:bg-border/40"
  CELL_CLASSES = "px-3 py-2.5 sm:px-5 sm:py-3"
  CELL_LINK_CLASSES = "#{CELL_CLASSES} block".freeze
  ACTIONS_CLASSES = "flex items-center justify-end gap-1"

  EMPTY_ROW_CLASSES = "px-5 py-16 text-center"
  EMPTY_ROW_ICON_CLASSES = "mx-auto mb-3 grid size-10 place-items-center rounded-full bg-background text-muted"

  Column = Data.define(:header, :html_options, :content, :actions)

  def initialize(records, href: nil, pagination: nil)
    @records = records
    @href = href
    @pagination = pagination
    @columns = []
  end

  def view_template(&)
    vanish(self, &)

    turbo_frame_tag(FRAME_ID, target: "main_content") { render_table }
  end

  def column(header = nil, **html_options, &content)
    @columns << Column.new(header:, html_options:, content:, actions: false)
  end

  def actions(&content)
    @columns << Column.new(header: nil, html_options: {}, content:, actions: true)
  end

  private

  def render_table
    div(class: "rounded-corner w-full overflow-hidden") do
      div(class: "overflow-x-auto") do
        table(class: TABLE_CLASSES) do
          render_head
          render_body
        end
      end

      Ui::Pagination(@pagination, turbo_frame: FRAME_ID, class: "border-t border-border") if @pagination
    end
  end

  def render_head
    thead(class: "bg-background/60") do
      tr do
        @columns.each do |column|
          next th(class: [HEADER_CELL_CLASSES, "w-px"]) unless column.header

          th(class: HEADER_CELL_CLASSES) { column.header }
        end
      end
    end
  end

  def render_body
    tbody do
      next render_empty_row if @records.none?

      @records.each do |record|
        tr(class: ROW_CLASSES) { @columns.each { |column| render_cell(column, record) } }
      end
    end
  end

  def render_cell(column, record)
    if column.actions
      render_actions_cell(column, record)
    elsif @href
      render_link_cell(column, record)
    else
      render_plain_cell(column, record)
    end
  end

  def render_actions_cell(column, record)
    td(class: [CELL_CLASSES, "whitespace-nowrap"]) do
      div(class: ACTIONS_CLASSES) { column.content.call(record) }
    end
  end

  def render_link_cell(column, record)
    td(**column.html_options) do
      a(href: @href.call(record), class: CELL_LINK_CLASSES) { column.content.call(record) }
    end
  end

  def render_plain_cell(column, record)
    td(**mix({ class: CELL_CLASSES }, column.html_options)) { column.content.call(record) }
  end

  def render_empty_row
    tr do
      td(colspan: @columns.size, class: EMPTY_ROW_CLASSES) do
        div(class: EMPTY_ROW_ICON_CLASSES) do
          span(class: "size-5") { render PhlexIcons::Icon.new("inbox") }
        end
        p(class: "text-sm text-muted") { t(".empty") }
      end
    end
  end
end
