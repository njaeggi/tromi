# frozen_string_literal: true

class Components::Ui::Card < Components::Base
  CLASSES = "rounded-corner flex flex-col"
  HEADER_CLASSES = "border-b border-border px-4 py-3 sm:px-5 sm:py-4"
  BODY_CLASSES = "p-4 sm:p-5"
  FOOTER_CLASSES = "rounded-b-2xl border-t border-border bg-background px-4 py-3 text-xs text-muted sm:px-5"

  def initialize(title:, subtitle: nil, footer: nil, **html_options)
    @title = title
    @subtitle = subtitle
    @footer = footer
    @html_options = html_options
  end

  def view_template(&)
    section(**mix({ class: CLASSES }, @html_options)) do
      div(class: HEADER_CLASSES) do
        h2(class: "text-sm font-semibold text-primary") { @title }
        p(class: "mt-0.5 text-xs text-muted") { @subtitle } if @subtitle
      end

      div(class: BODY_CLASSES, &)
      footer(class: FOOTER_CLASSES) { @footer } if @footer
    end
  end
end
