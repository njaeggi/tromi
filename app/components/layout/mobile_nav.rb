# frozen_string_literal: true

class Components::Layout::MobileNav < Components::Base
  include Components::Layout::MenuItems

  TOGGLE_CLASSES = "flex size-9 cursor-pointer list-none items-center justify-center rounded-lg text-primary " \
                   "transition-colors hover:bg-primary/[0.05] focus-visible:outline-none " \
                   "focus-visible:ring-2 focus-visible:ring-secondary/40 [&::-webkit-details-marker]:hidden"
  PANEL_CLASSES = "absolute inset-x-0 top-full border-b border-border bg-surface px-3 py-3 " \
                  "shadow-lg shadow-primary/10"

  DATA_ACTIONS = "click@window->details#closeOnOutsideClick keydown.esc@window->details#close"

  def view_template
    details(class: "group lg:hidden", data: { controller: "details", action: DATA_ACTIONS }) do
      summary(class: TOGGLE_CLASSES) do
        render PhlexIcons::Icon.new("menu", class: "size-5 group-open:hidden")
        render PhlexIcons::Icon.new("x", class: "hidden size-5 group-open:block")
      end

      # Links target the turbo frame, so the header is not re-rendered and the menu has to close itself
      nav(class: PANEL_CLASSES, data: { turbo_frame: "main_content", action: "click->details#close" }) do
        ul(class: "flex flex-col gap-1") { render_menu_items }
      end
    end
  end
end
