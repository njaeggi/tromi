# frozen_string_literal: true

class Components::Materials::Table < Components::Base
  def initialize(materials:, current_order: nil)
    @materials = materials
    @current_order = current_order
  end

  def view_template
    Ui::Table(@materials, href: -> { material_path(it) }, current_order: @current_order) do |table|
      table.column(t(".material"), order_key: :name) { Ui::NameWithSku(it) }
      table.column(t(".quantity"), order_key: :quantity) { value_with_unit(it.quantity, it.quantity_unit) }
      table.column(t(".cost_per_unit"), order_key: :unit_cost) { currency_per_unit(it.unit_cost, it.quantity_unit) }

      table.actions { render_actions(it) }
    end
  end

  private

  def render_actions(material)
    Ui::Button(href: material_qr_code_path(material), icon: "qr-code", variant: :plain, data: { turbo: "false" })
    Ui::Button(href: edit_material_path(material), icon: "pencil", variant: :plain)
    Ui::Dropdown(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
      menu.destroy_item(material_path(material))
    end
  end
end
