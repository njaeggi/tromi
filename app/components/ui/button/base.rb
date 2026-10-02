# frozen_string_literal: true

class Components::Ui::Button::Base < Components::Base
  BASE_CLASSES = "inline-flex items-center justify-center gap-1.5 text-sm font-medium cursor-pointer " \
                 "focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-secondary/40 " \
                 "focus-visible:ring-offset-2 focus-visible:ring-offset-background"

  VARIANTS = {
    primary: "rounded-lg px-2.5 py-2 bg-primary text-primary-foreground shadow-sm shadow-primary/20 " \
             "hover:bg-primary/85",
    outline: "rounded-lg px-2.5 py-2 bg-surface text-primary border border-border shadow-xs " \
             "hover:bg-background hover:border-primary/20",
    plain: "text-muted transition-colors hover:text-primary"
  }.freeze

  def initialize(title: nil, icon: nil, variant: :primary, **html_options)
    @title = title
    @icon = icon
    @variant = variant
    @html_options = html_options
  end

  private

  def render_content
    render PhlexIcons::Icon.new(@icon, class: "size-4") if @icon
    plain @title if @title
  end

  def options
    { **@html_options, class: classes }
  end

  def classes
    [BASE_CLASSES, VARIANTS.fetch(@variant), @html_options[:class]].compact.join(" ")
  end
end
