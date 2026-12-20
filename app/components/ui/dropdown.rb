# frozen_string_literal: true

class Components::Ui::Dropdown < Components::Base
  TRIGGER_CLASSES = "list-none [&::-webkit-details-marker]:hidden"
  MENU_CLASSES = "absolute right-0 z-20 mt-2 min-w-44 origin-top-right rounded-xl border border-border " \
                 "bg-surface p-1 shadow-lg shadow-primary/10"
  ITEM_CLASSES = "flex w-full items-center gap-2 rounded-lg px-2.5 py-2 text-sm transition-colors cursor-pointer"
  ITEM_VARIANTS = {
    default: "text-primary hover:bg-primary/5",
    destroy: "text-red-600 hover:bg-red-50"
  }.freeze
  DEFAULT_ITEM_CLASSES = [ITEM_CLASSES, ITEM_VARIANTS[:default]].freeze

  ICON_CLASSES = Components::Ui::Button::ICON_CLASSES
  CHEVRON_CLASSES = "#{ICON_CLASSES} opacity-70 group-open:rotate-180".freeze
  DATA_ACTIONS = "click@window->details#closeOnOutsideClick keydown.esc@window->details#close"

  def initialize(title: nil, icon: nil, variant: :primary, chevron: true)
    @title = title
    @icon = icon
    @variant = variant
    @chevron = chevron
  end

  def view_template(&)
    details(class: "group relative", data: { controller: "details", action: DATA_ACTIONS }) do
      render_trigger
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

  def button_item(title, url, icon: nil, variant: :default, **)
    button_to(url, class: [ITEM_CLASSES, ITEM_VARIANTS.fetch(variant)], **) do
      render PhlexIcons::Icon.new(icon, class: ICON_CLASSES) if icon
      plain title
    end
  end

  def destroy_item(url)
    button_item(
      t(".destroy"),
      url,
      method: :delete,
      icon: "trash-2",
      variant: :destroy,
      data: { turbo_confirm: t("global.confirm_destroy") }
    )
  end

  private

  # Reuse Button styling classes
  def render_trigger
    summary(class: [Ui::Button::BASE_CLASSES, Ui::Button::VARIANTS.fetch(@variant), TRIGGER_CLASSES]) do
      render PhlexIcons::Icon.new(@icon, class: ICON_CLASSES) if @icon
      plain @title if @title
      render PhlexIcons::Icon.new("chevron-down", class: CHEVRON_CLASSES) if @chevron
    end
  end
end
