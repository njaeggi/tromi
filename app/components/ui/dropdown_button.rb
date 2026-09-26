# frozen_string_literal: true

class Components::Ui::DropdownButton < Components::Base
  SUMMARY_CLASSES = [
    Components::Ui::ActionButton::BASE_CLASSES,
    Components::Ui::ActionButton::VARIANTS[:primary],
    "list-none"
  ].join(" ").freeze

  MENU_CLASSES = "absolute right-0 z-20 mt-2 min-w-44 origin-top-right rounded-xl border border-border " \
                 "bg-surface p-1 shadow-lg shadow-primary/10"
  ITEM_CLASSES = "flex items-center rounded-lg px-2.5 py-2 text-sm text-primary transition-colors " \
                 "hover:bg-primary/[0.05]"

  CHEVRON_CLASSES = "size-4 opacity-70 group-open:rotate-180"
  DATA_ACTIONS = "click@window->dropdown-close#closeOnOutsideClick keydown.esc@window->dropdown-close#close"

  def initialize(title:, icon: nil)
    @title = title
    @icon = icon
  end

  def view_template(&)
    details(class: "group relative", data: { controller: "dropdown-close", action: DATA_ACTIONS }) do
      summary(class: SUMMARY_CLASSES) do
        render PhlexIcons::Icon.new(@icon, class: "size-4") if @icon
        plain @title
        render PhlexIcons::Icon.new("chevron-down", class: CHEVRON_CLASSES)
      end

      div(class: MENU_CLASSES) { yield(self) }
    end
  end

  def item(title, href)
    a(href:, class: ITEM_CLASSES) { title }
  end
end
