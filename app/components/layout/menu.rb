# frozen_string_literal: true

class Components::Layout::Menu < Components::Base
  ITEMS = [
    { i18n_key: :dashboard, path: :root_path, icon: "layout-dashboard" },
    { i18n_key: :materials, path: :materials_path, icon: "boxes" },
    { i18n_key: :products, path: :products_path, icon: "shirt" }
  ].freeze

  BOTTOM_ITEMS = [
    { i18n_key: :settings, path: :edit_settings_path, icon: "settings" }
  ].freeze

  def view_template
    raise NotImplementedError, "#{self.class} must implement #view_template"
  end

  private

  def render_items = render_links(ITEMS)

  def render_bottom_items = render_links(BOTTOM_ITEMS)

  def render_links(items)
    items.each do |item|
      li { render link_for(item) }
    end
  end

  def link_for(item)
    path = public_send(item[:path])

    Components::Layout::Menu::Link.new(
      title: t("layout.menu.#{item[:i18n_key]}"),
      href: path,
      icon: item[:icon],
      active: current_page?(path)
    )
  end
end
