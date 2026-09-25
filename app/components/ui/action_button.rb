# frozen_string_literal: true

class Components::Ui::ActionButton < Components::Base
  BASE_CLASSES = "inline-flex items-center justify-center gap-1.5 text-sm rounded-md border-0 px-2.5 " \
                 "py-1.5 cursor-pointer transition-colors bg-primary text-secondary hover:bg-primary/90"

  def initialize(url, title: nil, icon: nil, **html_options)
    @url = url
    @title = title
    @icon = icon
    @html_options = html_options
  end

  def view_template
    button_to @url, **@html_options, class: classes do
      render PhlexIcons::Icon.new(@icon, class: "size-4") if @icon
      plain @title if @title
    end
  end

  private

  def classes
    [BASE_CLASSES, @html_options[:class]].compact.join(" ")
  end
end
