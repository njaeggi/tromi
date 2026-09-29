# frozen_string_literal: true

class Components::Layout::LeftNav < Components::Base
  MENU_ITEMS = [
    { i18n_key: :dashboard, path: :root_path, icon: "layout-dashboard" },
    { i18n_key: :materials, path: :materials_path, icon: "boxes" },
    { i18n_key: :products, path: :products_path, icon: "shirt" }
  ].freeze

  def view_template
    nav(class: "w-60 shrink-0 border-r border-border px-3 pt-6 pb-4", data: { turbo_frame: "main_content" }) do
      ul(class: "sticky top-20 flex flex-col gap-1") do
        MENU_ITEMS.each do |item|
          li { render nav_link_for(item) }
        end
      end
    end
  end

  private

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
