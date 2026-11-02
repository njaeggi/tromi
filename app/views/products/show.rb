# frozen_string_literal: true

class Views::Products::Show < Views::Base
  def initialize(product:)
    @product = product
  end

  def view_template
    Ui::PageHeader(
      title: @product.to_s,
      subtitle: timestamps(@product),
      back_path: collection_path(@product.collection),
      back_title: @product.collection.to_s
    ) do
      render_export_button
      render_edit_button
      render_overflow_button
    end

    div(class: "flex flex-col gap-6") do
      render_stats
      render_bill_of_materials
    end
  end

  private

  def render_export_button
    Ui::Dropdown(title: t(".export.title"), icon: "file-down", variant: :outline) do |menu|
      menu.dialog_item(t(".export.care_label"), Components::Products::CareLabelDialog::ID)
    end

    Components::Products::CareLabelDialog(product: @product)
  end

  def render_edit_button
    Ui::Button(
      href: edit_collection_product_path(@product.collection, @product), title: t("global.edit"), icon: "pencil"
    )
  end

  def render_overflow_button
    Ui::Dropdown(icon: "ellipsis", variant: :outline, chevron: false) do |menu|
      menu.destroy_item(collection_product_path(@product.collection, @product))
    end
  end

  def render_stats
    div(class: "grid grid-cols-2 gap-4 lg:grid-cols-4") do
      render_stat(:material_cost) { number_to_currency(@product.material_cost) }
      render_stat(:line) { Product.human_enum_name(:line, @product.line) }
      render_stat(:country_of_origin) { country_name(@product.manufacturing_country) }
    end
  end

  def render_stat(key, &)
    Ui::Card(title: t(".stats.#{key}.title")) do
      div(class: "text-lg font-semibold tracking-tight text-primary", &)
    end
  end

  def render_bill_of_materials
    Ui::Table(@product.bill_of_materials) do |table|
      table.column(t(".table.material")) { Ui::NameWithSku(it.material) }
      table.column(t(".table.composition")) { it.material_composition }
      table.column(t(".table.quantity")) { value_with_unit(it.quantity, it.material_quantity_unit) }
      table.column(t(".table.cost_per_unit")) do |bill_of_material|
        currency_per_unit(bill_of_material.material_unit_cost, bill_of_material.material_quantity_unit)
      end
      table.column(t(".table.cost")) { number_to_currency(it.cost) }
    end
  end
end
