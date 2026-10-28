# frozen_string_literal: true

class Components::Ui::Button < Components::Base
  BASE_CLASSES = "inline-flex items-center justify-center gap-1 text-xs font-medium cursor-pointer " \
                 "focus-ring focus-visible:ring-offset-2 sm:gap-1.5 sm:text-sm"

  ICON_CLASSES = "size-3.5 sm:size-4"

  VARIANTS = {
    primary: "rounded-lg px-2 py-1.5 bg-primary text-primary-foreground shadow-sm shadow-primary/20 " \
             "hover:bg-primary/85 sm:px-2.5 sm:py-2",
    outline: "rounded-lg px-2 py-1.5 bg-surface text-primary border border-border shadow-xs " \
             "hover:bg-background hover:border-primary/20 sm:px-2.5 sm:py-2",
    plain: "rounded-md p-1.5 text-muted transition-colors hover:bg-background hover:text-primary"
  }.freeze

  # rubocop:disable-next Metrics/ParameterLists
  def initialize(title: nil, icon: nil, variant: :primary, href: nil, method: nil, type: "button", **html_options)
    @title = title
    @icon = icon
    @variant = variant
    @href = href
    @method = method
    @type = type
    @html_options = html_options
  end

  def view_template
    if @method
      button_to(@href, method: @method, **options) { render_content }
    elsif @href
      a(href: @href, **options) { render_content }
    else
      button(type: @type, **options) { render_content }
    end
  end

  private

  def render_content
    render PhlexIcons::Icon.new(@icon, class: ICON_CLASSES) if @icon
    plain @title if @title
  end

  def options
    mix({ class: [BASE_CLASSES, VARIANTS.fetch(@variant)] }, @html_options)
  end
end
