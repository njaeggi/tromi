# frozen_string_literal: true

class Views::Products::Show < Views::Base
  TABLE_HEADERS = [
    "views.products.show.table.material",
    "views.products.show.table.composition",
    "views.products.show.table.quantity",
    "views.products.show.table.cost_per_unit",
    "views.products.show.table.cost"
  ].freeze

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
      Ui::Button::Edit(
        edit_collection_product_path(@product.collection, @product), title: t("global.edit"), variant: :primary
      )
      Ui::Button::Menu(icon: "ellipsis", variant: :outline, chevron: false) do |menu|
        menu.destroy_item(collection_product_path(@product.collection, @product))
      end
    end

    div(class: "flex flex-col gap-6") do
      render_stats
      render_bill_of_materials
    end
  end

  private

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
    Ui::Table(@product.bill_of_materials, table_headers: TABLE_HEADERS) do |bill_of_material, table|
      table.row do |row|
        row.cell do
          plain bill_of_material.name
          div(class: "mt-0.5 text-xs text-muted") { bill_of_material.sku }
        end
        row.cell { bill_of_material.composition }
        row.cell { value_with_unit(bill_of_material.quantity, bill_of_material.quantity_unit) }
        row.cell { currency_per_unit(bill_of_material.unit_cost, bill_of_material.quantity_unit) }
        row.cell { number_to_currency(bill_of_material.cost) }
      end
    end
  end
end
