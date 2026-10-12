# frozen_string_literal: true

module Components::Layout::MenuItems
  MENU_ITEMS = [
    { i18n_key: :dashboard, path: :root_path, icon: "layout-dashboard" },
    { i18n_key: :materials, path: :materials_path, icon: "boxes" },
    { i18n_key: :products, path: :products_path, icon: "shirt" }
  ].freeze

  private

  def render_menu_items
    MENU_ITEMS.each do |item|
      li { render nav_link_for(item) }
    end
  end

  def nav_link_for(item)
    path = public_send(item[:path])

    Components::Layout::NavLink.new(
      title: t("layout.left_nav.#{item[:i18n_key]}"),
      href: path,
      icon: item[:icon],
      active: current_page?(path)
    )
  end
end
