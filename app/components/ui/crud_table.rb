# frozen_string_literal: true

class Components::Ui::CrudTable < Components::Base
  HEADER_CELL_CLASSES = "px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide"
  CELL_CLASSES = "px-5 py-3.5 align-middle text-primary"

  def initialize(records, table_headers: [], action_header: false)
    @records = records
    @table_headers = table_headers
    @action_header = action_header
  end

  def view_template(&block)
    div(class: "w-full overflow-x-auto rounded-lg border border-gray-200 bg-white") do
      table(class: "w-full text-sm text-left") do
        render_head
        render_body(&block)
      end
    end
  end

  def cell(**html_options, &block)
    html_options[:class] = [ CELL_CLASSES, html_options[:class] ].compact.join(" ")
    td(**html_options, &block)
  end

  def actions_cell(**html_options, &block)
    html_options[:class] = [ "whitespace-nowrap", html_options[:class] ].compact.join(" ")
    cell(**html_options) do
      div(class: "flex items-center justify-end gap-2", &block)
    end
  end

  private

  def render_head
    thead(class: "bg-gray-50") do
      tr do
        @table_headers.each do |header|
          th(class: HEADER_CELL_CLASSES) { t(header) }
        end

        if @action_header
          th(class: [ HEADER_CELL_CLASSES, "text-right" ].join(" ")) do
            t("components.ui.crud_table.actions")
          end
        end
      end
    end
  end

  def render_body(&block)
    tbody(class: "divide-y divide-gray-200") do
      if @records.any?
        @records.each do |record|
          tr(class: "hover:bg-gray-50") do
            yield(record, self)
          end
        end
      else
        render_empty_row
      end
    end
  end

  def render_empty_row
    tr do
      td(colspan: @table_headers.size, class: "py-12 text-center text-gray-500") { t(".empty") }
    end
  end
end
