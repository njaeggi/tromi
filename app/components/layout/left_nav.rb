# frozen_string_literal: true

class Components::Layout::LeftNav < Components::Base
  MENU_ITEMS = [
    { i18n_key: :dashboard, path: :root_path, icon: "layout-dashboard" },
    { i18n_key: :materials, path: :materials_path, icon: "boxes" }
  ].freeze

  def view_template
    nav(class: "w-56 shrink-0 pt-8 px-3 pb-4 border-r border-primary/10", data: { turbo_frame: "main_content" }) do
      ul(class: "flex flex-col gap-0.5") do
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
