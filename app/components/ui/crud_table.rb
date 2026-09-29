# frozen_string_literal: true

class Components::Ui::CrudTable < Components::Base
  HEADER_CELL_CLASSES = "px-5 py-3 text-[11px] font-semibold text-muted uppercase tracking-wider"
  CELL_CLASSES = "px-5 py-3.5 align-middle text-primary"

  def initialize(records, table_headers: [], action_header: false)
    @records = records
    @table_headers = table_headers
    @action_header = action_header
  end

  def view_template(&)
    div(class: "w-full overflow-x-auto rounded-2xl border border-border bg-surface shadow-sm") do
      table(class: "w-full text-sm text-left") do
        render_head
        render_body(&)
      end
    end
  end

  def cell(**html_options, &)
    html_options[:class] = [CELL_CLASSES, html_options[:class]].compact.join(" ")
    td(**html_options, &)
  end

  def link_cell(href, **html_options, &)
    cell(**html_options) do
      a(href:, class: "after:absolute after:inset-0 focus-visible:outline-none", &)
    end
  end

  def actions_cell(**html_options, &)
    html_options[:class] = ["whitespace-nowrap", html_options[:class]].compact.join(" ")
    cell(**html_options) do
      div(class: "flex items-center justify-end gap-1", &)
    end
  end

  private

  def render_head
    thead(class: "border-b border-border bg-background/60") do
      tr do
        @table_headers.each do |header|
          th(class: HEADER_CELL_CLASSES) { t(header) }
        end

        if @action_header
          th(class: [HEADER_CELL_CLASSES, "text-right"].join(" ")) do
            t("components.ui.crud_table.actions")
          end
        end
      end
    end
  end

  def render_body(&)
    tbody(class: "divide-y divide-border") do
      if @records.any?
        @records.each do |record|
          tr(class: "relative transition-colors hover:bg-background/60 focus-within:bg-background/60") do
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
      td(colspan: @table_headers.size, class: "px-5 py-16 text-center") do
        div(class: "mx-auto mb-3 grid size-10 place-items-center rounded-full bg-background text-muted") do
          span(class: "size-5") { render PhlexIcons::Icon.new("inbox") }
        end
        p(class: "text-sm text-muted") { t(".empty") }
      end
    end
  end
end
