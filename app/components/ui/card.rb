# frozen_string_literal: true

class Components::Ui::Card < Components::Base
  CLASSES = "rounded-corner flex flex-col gap-4 p-4 sm:gap-5 sm:p-5"

  def initialize(title:, subtitle: nil, **html_options)
    @title = title
    @subtitle = subtitle
    @html_options = html_options
  end

  def view_template(&)
    section(**mix({ class: CLASSES }, @html_options)) do
      div do
        h2(class: "text-sm font-semibold text-primary") { @title }
        p(class: "mt-0.5 text-xs text-muted") { @subtitle } if @subtitle
      end

      yield
    end
  end
end
