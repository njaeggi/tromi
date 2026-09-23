# frozen_string_literal: true

class Components::Layout::NavLink < Components::Base
  BASE_CLASSES = "flex items-center gap-2.5 rounded-md px-2.5 py-1.5 text-sm transition-colors"
  ACTIVE_CLASSES = "bg-primary/[0.07] text-primary font-medium"
  INACTIVE_CLASSES = "text-primary/70 hover:bg-primary/[0.04] hover:text-primary"

  def initialize(title:, href:, icon:, active: false)
    @title = title
    @href = href
    @icon = icon
    @active = active
  end

  def view_template
    a(href: @href, class: link_classes) do
      span(class: icon_classes) { render Components::Ui::Icon.new(@icon) }
      plain @title
    end
  end

  private

  def link_classes
    "#{BASE_CLASSES} #{@active ? ACTIVE_CLASSES : INACTIVE_CLASSES}"
  end

  def icon_classes
    "size-4 shrink-0 #{@active ? "text-primary" : "text-primary/50"}"
  end
end
