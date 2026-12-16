# frozen_string_literal: true

class Components::Ui::PeriodNavigation < Components::Base
  CONTAINER_CLASSES = "flex items-center justify-between gap-4"
  TITLE_CLASSES = "w-32 text-center text-sm font-semibold text-primary sm:w-36 sm:text-base"

  def initialize(title:, subtitle:, previous_path:, next_path:, **html_options)
    @title = title
    @subtitle = subtitle
    @previous_path = previous_path
    @next_path = next_path
    @html_options = html_options
  end

  def view_template
    div(**mix({ class: CONTAINER_CLASSES }, @html_options)) do
      div(class: "flex items-center gap-2") do
        Ui::Button(href: @previous_path, icon: "chevron-left", variant: :outline)
        h2(class: TITLE_CLASSES) { @title }
        Ui::Button(href: @next_path, icon: "chevron-right", variant: :outline)
      end

      p(class: "text-xs text-muted") { @subtitle }
    end
  end
end
