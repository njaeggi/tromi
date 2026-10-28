# frozen_string_literal: true

class Components::Ui::Dropdown < Components::Ui::Button::Base
  MENU_CLASSES = "absolute right-0 z-20 mt-2 min-w-44 origin-top-right rounded-xl border border-border " \
                 "bg-surface p-1 shadow-lg shadow-primary/10"
  ITEM_CLASSES = "flex w-full items-center gap-2 rounded-lg px-2.5 py-2 text-sm transition-colors cursor-pointer"
  DEFAULT_ITEM_CLASSES = "#{ITEM_CLASSES} text-primary hover:bg-primary/5".freeze
  DESTROY_ITEM_CLASSES = "#{ITEM_CLASSES} text-red-600 hover:bg-red-50".freeze

  CHEVRON_CLASSES = "#{ICON_CLASSES} opacity-70 group-open:rotate-180".freeze
  DATA_ACTIONS = "click@window->details#closeOnOutsideClick keydown.esc@window->details#close"

  def initialize(chevron: true, **)
    @chevron = chevron
    super(**)
  end

  def view_template(&)
    details(class: "group relative", data: { controller: "details", action: DATA_ACTIONS }) do
      summary(**options) do
        render_content
        render PhlexIcons::Icon.new("chevron-down", class: CHEVRON_CLASSES) if @chevron
      end

      div(class: MENU_CLASSES) { yield(self) }
    end
  end

  def link_item(title, href)
    a(href:, class: DEFAULT_ITEM_CLASSES) { title }
  end

  def dialog_item(title, dialog_id)
    button(
      type: "button",
      class: DEFAULT_ITEM_CLASSES,
      commandfor: dialog_id,
      command: "show-modal",
      data: { action: "details#close" }
    ) { title }
  end

  def destroy_item(url)
    button_to(url, method: :delete, class: DESTROY_ITEM_CLASSES, data: { turbo_confirm: t(".confirm") }) do
      render PhlexIcons::Icon.new("trash-2", class: ICON_CLASSES)
      plain t(".destroy")
    end
  end

  private

  def options
    mix(super, class: "list-none [&::-webkit-details-marker]:hidden")
  end
end
