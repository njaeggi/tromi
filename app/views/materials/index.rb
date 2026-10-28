# frozen_string_literal: true

class Views::Materials::Index < Views::Base
  def initialize(materials:)
    @materials = materials
  end

  def view_template
    Ui::PageHeader(title: t(".title")) do
      render_qr_codes_button
      render_new_material_button
    end

    render_table
  end

  private

  def render_qr_codes_button
    Ui::Button::Navigate(
      material_qr_codes_path,
      title: t(".qr_codes"),
      icon: "qr-code",
      variant: :outline,
      data: { turbo: "false" }
    )
  end

  def render_new_material_button
    Ui::Dropdown(title: t("global.new"), icon: "plus") do |menu|
      Material::TYPES.each do |type|
        menu.link_item(type.constantize.model_name.human, new_material_path(type:))
      end
    end
  end

  def render_table
    Ui::Table(@materials, href: -> { material_path(it) }) do |table|
      table.column(t(".table.material")) { Ui::NameWithSku(it) }
      table.column(t(".table.quantity")) { value_with_unit(it.quantity, it.quantity_unit) }
      table.column(t(".table.cost_per_unit")) { currency_per_unit(it.unit_cost, it.quantity_unit) }

      table.actions { render_actions(it) }
    end
  end

  def render_actions(material)
    Ui::Button::Navigate(
      material_qr_code_path(material), icon: "qr-code", variant: :plain, data: { turbo: "false" }
    )
    Ui::Button::Edit(edit_material_path(material), variant: :plain)
    Ui::Dropdown(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
      menu.destroy_item(material_path(material))
    end
  end
end
