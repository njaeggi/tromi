# frozen_string_literal: true

class Components::Layout::Menu::Link < Components::Base
  LINK_CLASSES = "group flex items-center gap-2.5 rounded-lg px-2.5 py-2 text-sm transition-all duration-150"
  ACTIVE_CLASSES = "bg-surface text-primary font-medium shadow-sm ring-1 ring-border"
  INACTIVE_CLASSES = "text-muted hover:bg-primary/[0.04] hover:text-primary"

  ICON_CLASSES = "size-4 shrink-0 transition-colors"

  def initialize(title:, href:, icon:, active: false)
    @title = title
    @href = href
    @icon = icon
    @active = active
  end

  def view_template
    a(href: @href, class: link_classes, data: { turbo_frame: "main_content" }) do
      span(class: icon_classes) { render PhlexIcons::Icon.new(@icon) }
      plain @title
    end
  end

  private

  def link_classes
    "#{LINK_CLASSES} #{@active ? ACTIVE_CLASSES : INACTIVE_CLASSES}"
  end

  def icon_classes
    "#{ICON_CLASSES} #{@active ? 'text-secondary' : 'text-primary/40 group-hover:text-primary/70'}"
  end
end
