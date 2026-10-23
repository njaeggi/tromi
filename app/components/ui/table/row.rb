# frozen_string_literal: true

# With href every cell links to it.
class Components::Ui::Table::Row < Components::Base
  ROW_CLASSES = "group transition-colors not-last:*:border-b *:border-border/60 hover:bg-border/60 " \
                "focus-within:bg-border/40"
  CELL_CLASSES = "px-3 py-2.5 sm:px-5 sm:py-3"
  CELL_LINK_CLASSES = "#{CELL_CLASSES} block".freeze

  def initialize(href: nil, **html_options)
    @href = href
    @html_options = html_options
  end

  def view_template
    tr(**mix({ class: ROW_CLASSES }, @html_options)) { yield(self) }
  end

  def cell(**html_options, &)
    return td(**mix({ class: CELL_CLASSES }, html_options), &) unless @href

    td(**html_options) do
      a(href: @href, class: CELL_LINK_CLASSES, &)
    end
  end

  # This can be used to lay out multiple items like buttons side by side in a single cell
  # Because the main use for now is action buttons we don't like the items inside even on
  # a clickable row
  def group_cell(**html_options, &)
    td(**mix({ class: [CELL_CLASSES, "whitespace-nowrap"] }, html_options)) do
      div(class: "flex items-center justify-end gap-1", &)
    end
  end
end
