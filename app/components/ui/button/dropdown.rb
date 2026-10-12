# frozen_string_literal: true

class Components::Ui::Button::Dropdown < Components::Ui::Button::Base
  MENU_CLASSES = "absolute right-0 z-20 mt-2 min-w-44 origin-top-right rounded-xl border border-border " \
                 "bg-surface p-1 shadow-lg shadow-primary/10"
  ITEM_CLASSES = "flex items-center rounded-lg px-2.5 py-2 text-sm text-primary transition-colors " \
                 "hover:bg-primary/[0.05]"

  CHEVRON_CLASSES = "#{ICON_CLASSES} opacity-70 group-open:rotate-180".freeze
  DATA_ACTIONS = "click@window->details#closeOnOutsideClick keydown.esc@window->details#close"

  def view_template(&)
    details(class: "group relative", data: { controller: "details", action: DATA_ACTIONS }) do
      summary(**options) do
        render_content
        render PhlexIcons::Icon.new("chevron-down", class: CHEVRON_CLASSES)
      end

      div(class: MENU_CLASSES) { yield(self) }
    end
  end

  def item(title, href)
    a(href:, class: ITEM_CLASSES) { title }
  end

  private

  def classes
    "#{super} list-none [&::-webkit-details-marker]:hidden"
  end
end
