# frozen_string_literal: true

class Components::Ui::DropdownButton < Components::Base
  MENU_CLASSES = "absolute right-0 z-10 mt-1 min-w-40 rounded-md border border-gray-200 bg-white py-1 shadow-md"
  ITEM_CLASSES = "block px-3 py-1.5 text-sm text-primary hover:bg-gray-50"
  DATA_ACTIONS = "click@window->dropdown-close#closeOnOutsideClick keydown.esc@window->dropdown-close#close"

  def initialize(title:, icon: nil)
    @title = title
    @icon = icon
  end

  def view_template(&)
    details(class: "relative", data: { controller: "dropdown-close", action: DATA_ACTIONS }) do
      summary(class: Components::Ui::ActionButton::BASE_CLASSES) do
        render PhlexIcons::Icon.new(@icon, class: "size-4") if @icon
        plain @title
        render PhlexIcons::Icon.new("chevron-down", class: "size-4")
      end

      div(class: MENU_CLASSES) { yield(self) }
    end
  end

  def item(title, href)
    a(href:, class: ITEM_CLASSES) { title }
  end
end
