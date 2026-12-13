# frozen_string_literal: true

class Components::Layout::Menu::Mobile < Components::Layout::Menu
  TOGGLE_CLASSES = "flex size-9 cursor-pointer list-none items-center justify-center rounded-lg text-primary " \
                   "transition-colors hover:bg-primary/5 focus-ring [&::-webkit-details-marker]:hidden"
  PANEL_CLASSES = "absolute inset-x-0 top-full border-b border-border bg-surface px-3 py-3 " \
                  "shadow-lg shadow-primary/10"

  DATA_ACTIONS = "click@window->details#closeOnOutsideClick keydown.esc@window->details#close"

  def view_template
    details(class: "group lg:hidden", data: { controller: "details", action: DATA_ACTIONS }) do
      summary(class: TOGGLE_CLASSES) do
        render PhlexIcons::Icon.new("menu", class: "size-5 group-open:hidden")
        render PhlexIcons::Icon.new("x", class: "hidden size-5 group-open:block")
      end

      nav(class: PANEL_CLASSES, data: { controller: "menu", action: "#{CONTROLLER_ACTIONS} click->details#close" }) do
        ul(class: "flex flex-col gap-1") { render_items }
        ul(class: "mt-3 flex flex-col gap-1 border-t border-border pt-3") { render_bottom_items }
        div(class: "mt-3") { render_version }
      end
    end
  end
end
