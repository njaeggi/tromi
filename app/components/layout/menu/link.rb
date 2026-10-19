# frozen_string_literal: true

class Components::Layout::Menu::Link < Components::Base
  # Active styling is handled with aria-current so the menu Stimulus controller
  # only has to toggle the attribute
  LINK_CLASSES = "group flex items-center gap-2.5 rounded-lg px-2.5 py-2 text-sm text-muted transition-all " \
                 "duration-150 hover:bg-primary/[0.04] hover:text-primary " \
                 "aria-[current=page]:bg-surface aria-[current=page]:font-medium aria-[current=page]:text-primary " \
                 "aria-[current=page]:shadow-sm aria-[current=page]:ring-1 aria-[current=page]:ring-border"
  ICON_CLASSES = "size-4 shrink-0 text-primary/40 transition-colors group-hover:text-primary/70 " \
                 "group-aria-[current=page]:text-secondary"

  def initialize(title:, href:, icon:, active: false)
    @title = title
    @href = href
    @icon = icon
    @active = active
  end

  def view_template
    a(
      href: @href,
      class: LINK_CLASSES,
      aria: { current: ("page" if @active) },
      data: { turbo_frame: "main_content", menu_target: "link" }
    ) do
      span(class: ICON_CLASSES) { render PhlexIcons::Icon.new(@icon) }
      plain @title
    end
  end
end
