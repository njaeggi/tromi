# frozen_string_literal: true

class Components::Ui::Button < Components::Base
  BASE_CLASSES = "flex items-center gap-1.5 text-sm rounded-md px-2.5 py-1.5 border-0 cursor-pointer transition-colors bg-primary text-secondary hover:bg-primary/90"

  def initialize(title, url, **html_options)
    @title = title
    @url = url
    @html_options = html_options
  end

  def view_template
    button_to @title, @url, **@html_options, class: classes
  end

  private

  def classes
    [ BASE_CLASSES, @html_options[:class] ].compact.join(" ")
  end
end
