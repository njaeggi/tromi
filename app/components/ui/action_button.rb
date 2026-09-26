# frozen_string_literal: true

class Components::Ui::ActionButton < Components::Base
  BASE_CLASSES = "inline-flex items-center justify-center gap-1.5 rounded-lg px-2.5 py-2 text-sm font-medium " \
                 "cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-secondary/40 " \
                 "focus-visible:ring-offset-2 focus-visible:ring-offset-background"

  VARIANTS = {
    primary: "bg-primary text-primary-foreground shadow-sm shadow-primary/20 hover:bg-primary/85",
    outline: "bg-surface text-primary border border-border shadow-xs hover:bg-background hover:border-primary/20",
  }.freeze

  def initialize(url, title: nil, icon: nil, variant: :primary, **html_options)
    @url = url
    @title = title
    @icon = icon
    @variant = variant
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
    [BASE_CLASSES, VARIANTS.fetch(@variant), @html_options[:class]].compact.join(" ")
  end
end
