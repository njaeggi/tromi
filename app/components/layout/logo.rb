# frozen_string_literal: true

class Components::Layout::Logo < Components::Base
  def initialize(**html_options)
    @html_options = html_options
  end

  def view_template
    img(src: "/icon.svg", alt: "", **@html_options)
  end
end
