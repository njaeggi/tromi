# frozen_string_literal: true

class Components::Layout::Menu::LeftNav < Components::Layout::Menu
  def view_template
    nav(class: "hidden w-60 shrink-0 border-r border-border px-3 pt-6 pb-4 lg:block",
        data: { controller: "menu", action: CONTROLLER_ACTIONS }) do
      div(class: "sticky top-20 flex h-[calc(100vh-6rem)] flex-col justify-between") do
        ul(class: "flex flex-col gap-1") { render_items }
        ul(class: "flex flex-col gap-1") { render_bottom_items }
      end
    end
  end
end
