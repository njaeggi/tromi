# frozen_string_literal: true

class Views::Materials::Index < Views::Base
  TABLE_HEADERS = [
    "views.materials.index.table.material",
    "views.materials.index.table.quantity",
    "views.materials.index.table.cost_per_unit"
  ].freeze

  def initialize(materials:)
    @materials = materials
  end

  def view_template
    div(class: "mb-6 flex items-end justify-between gap-4") do
      h1(class: "text-2xl font-semibold tracking-tight") { t(".title") }

      div(class: "flex items-center gap-2") do
        render_qr_codes_button
        render_new_material_button
      end
    end

    render_table
  end

  private

  def render_qr_codes_button
    render Components::Ui::ActionButton.new(
      material_qr_codes_path,
      title: t(".qr_codes"),
      icon: "qr-code",
      method: :get,
      variant: :outline,
      form: { data: { turbo: false } }
    )
  end

  def render_new_material_button
    render Components::Ui::DropdownButton.new(title: t("global.new"), icon: "plus") do |dropdown|
      Material::TYPES.each do |type|
        dropdown.item(type.constantize.model_name.human, new_material_path(type:))
      end
    end
  end

  def render_table
    render Components::Ui::CrudTable.new(@materials, table_headers: TABLE_HEADERS,
                                                     action_header: true) do |material, table|
      table.cell do
        div(class: "font-medium") { material.name }
        div(class: "mt-0.5 font-mono text-xs text-muted") { material.sku }
      end

      table.cell do
        number_with_precision(material.quantity, strip_insignificant_zeros: true)
      end

      table.cell do
        number_to_currency(material.unit_cost)
      end

      table.actions_cell do
        qr_code_button(material)
        edit_button(material)
        destroy_button(material)
      end
    end
  end

  def qr_code_button(material)
    render Components::Ui::ActionButton.new(
      material_qr_code_path(material),
      icon: "qr-code",
      method: :get,
      variant: :outline,
      form: { data: { turbo: false } }
    )
  end

  def edit_button(material)
    render Components::Ui::ActionButton.new(
      edit_material_path(material),
      icon: "pencil",
      method: :get,
      variant: :outline
    )
  end

  def destroy_button(material)
    render Components::Ui::ActionButton.new(
      material_path(material),
      icon: "trash-2",
      method: :delete,
      variant: :outline,
      data: { turbo_confirm: t(".table.confirm_destroy") }
    )
  end
end
