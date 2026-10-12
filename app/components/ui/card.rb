# frozen_string_literal: true

class Components::Ui::Card < Components::Base
  def initialize(title:, subtitle:, **html_options)
    @title = title
    @subtitle = subtitle
    @html_options = html_options
  end

  def view_template(&)
    section(**@html_options, class: classes) do
      div(class: "mb-4") do
        h2(class: "text-sm font-semibold text-primary") { @title }
        p(class: "mt-0.5 text-xs text-muted") { @subtitle }
      end

      yield
    end
  end

  private

  def classes
    ["rounded-2xl border border-border bg-surface p-4 shadow-sm sm:p-5", @html_options[:class]].compact.join(" ")
  end
end
