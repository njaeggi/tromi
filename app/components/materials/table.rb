# frozen_string_literal: true

class Components::Materials::Table < Components::Base
  def initialize(materials:)
    @materials = materials
  end

  def view_template
    Ui::Table(@materials, href: -> { material_path(it) }) do |table|
      table.column(t(".material")) { Ui::NameWithSku(it) }
      table.column(t(".quantity")) { value_with_unit(it.quantity, it.quantity_unit) }
      table.column(t(".cost_per_unit")) { currency_per_unit(it.unit_cost, it.quantity_unit) }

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
