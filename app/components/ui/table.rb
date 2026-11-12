# frozen_string_literal: true

class Components::Ui::Table < Components::Base
  include Phlex::Rails::Helpers::TurboFrameTag
  include Phlex::Rails::Helpers::URLFor
  include Phlex::Rails::Helpers::Request

  FRAME_ID = "table_frame"

  TABLE_CLASSES = "w-full border-separate border-spacing-0 text-left text-xs sm:text-sm"
  HEADER_CELL_CLASSES = "whitespace-nowrap border-b border-border px-3 py-2.5 text-xs font-medium uppercase " \
                        "tracking-wider text-muted sm:px-5"
  ORDER_LINK_CLASSES = "-mx-1 inline-flex items-center gap-1 rounded-sm px-1 uppercase transition-colors focus-ring " \
                       "hover:text-primary"

  ROW_CLASSES = "group transition-colors not-last:*:border-b *:border-border/60 hover:bg-border/60 " \
                "focus-within:bg-border/40"
  CELL_CLASSES = "px-3 py-2.5 sm:px-5 sm:py-3"
  CELL_LINK_CLASSES = "#{CELL_CLASSES} block".freeze
  ACTIONS_CLASSES = "flex items-center justify-end gap-1"

  EMPTY_ROW_CLASSES = "px-5 py-16 text-center"
  EMPTY_ROW_ICON_CLASSES = "mx-auto mb-3 grid size-10 place-items-center rounded-full bg-background text-muted"

  Column = Data.define(:header, :order_key, :html_options, :content, :actions)

  def initialize(records, href: nil, pagination: nil, current_order: nil, current_filters: {})
    @records = records
    @href = href
    @pagination = pagination
    @current_order = current_order
    @current_filters = current_filters
    @columns = []
  end

  def view_template(&)
    vanish(self, &)

    turbo_frame_tag(FRAME_ID, target: "main_content") do
      Ui::TableFilters(@current_filters, &@filters) if @filters
      render_table
    end
  end

  def filters(&content)
    @filters = content
  end

  def column(header = nil, order_key: nil, **html_options, &content)
    @columns << Column.new(header:, order_key:, html_options:, content:, actions: false)
  end

  def actions(&content)
    @columns << Column.new(header: nil, order_key: nil, html_options: {}, content:, actions: true)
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
      tr { @columns.each { render_header_cell(it) } }
    end
  end

  def render_header_cell(column)
    th(class: [HEADER_CELL_CLASSES, ("w-px" unless column.header)]) do
      if orderable?(column)
        render_order_link(column)
      else
        plain column.header
      end
    end
  end

  def render_order_link(column)
    a(
      href: order_url(column.order_key),
      class: ORDER_LINK_CLASSES,
      data: { turbo_frame: FRAME_ID, turbo_action: "advance" }
    ) do
      plain column.header
      render_order_icon(column)
    end
  end

  def render_order_icon(column)
    if @current_order.ordered_by?(column.order_key)
      icon = @current_order.direction == "asc" ? "chevron-up" : "chevron-down"
      render PhlexIcons::Icon.new(icon, class: "size-3.5")
    else
      render PhlexIcons::Icon.new("chevrons-up-down", class: "size-3.5 opacity-50")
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

  def order_url(key)
    url_for(request.query_parameters.merge(order: key, order_direction: @current_order.next_direction(key), page: nil))
  end

  def orderable?(column) = @current_order && column.order_key
end
