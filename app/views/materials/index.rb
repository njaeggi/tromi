# frozen_string_literal: true

class Views::Materials::Index < Views::Base
  TABLE_HEADERS = [
    "views.materials.index.table.material",
    "views.materials.index.table.quantity",
    "views.materials.index.table.cost_per_unit",
    nil
  ].freeze

  def initialize(materials:)
    @materials = materials
  end

  def view_template
    div(class: "mb-6 flex items-end justify-between gap-4") do
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }

      div(class: "flex items-center gap-2") do
        render_qr_codes_button
        render_new_material_button
      end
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
    Ui::Button::Menu(title: t("global.new"), icon: "plus") do |menu|
      Material::TYPES.each do |type|
        menu.item(type.constantize.model_name.human, new_material_path(type:))
      end
    end
  end

  def render_table
    Ui::Table(@materials, table_headers: TABLE_HEADERS) do |material, table|
      table.row(href: material_path(material)) do |row|
        row.cell do
          div { material.name }
          div(class: "mt-0.5 font-mono text-xs text-muted") { material.sku }
        end

        row.cell { render_quantity(material) }

        row.cell do
          number_to_currency(material.unit_cost)
        end

        row.group_cell do
          Ui::Button::Navigate(
            material_qr_code_path(material), icon: "qr-code", variant: :plain, data: { turbo: "false" }
          )
          Ui::Button::Edit(edit_material_path(material), variant: :plain)
          Ui::Button::Menu(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
            menu.destroy_item(material_path(material))
          end
        end
      end
    end
  end

  def render_quantity(material)
    plain number_with_precision(material.quantity, strip_insignificant_zeros: true)
    whitespace
    span(class: "text-muted") { human_unit(material.quantity_unit) }
  end
end
