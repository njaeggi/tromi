# frozen_string_literal: true

class Views::Products::Index < Views::Base
  TABLE_HEADERS = [
    "views.products.index.table.product",
    "views.products.index.table.material_cost"
  ].freeze

  def initialize(products:)
    @products = products
  end

  def view_template
    div(class: "mb-6 flex items-end justify-between gap-4") do
      h1(class: "text-2xl font-semibold tracking-tight") { t(".title") }

      render Components::Ui::Button::Navigate.new(new_product_path, title: t("global.new"), icon: "plus")
    end

    render_table
  end

  private

  def render_table
    render Components::Ui::CrudTable.new(@products, table_headers: TABLE_HEADERS) do |product, table|
      table.link_cell(product_path(product)) do
        div(class: "font-medium") { product.name }
        div(class: "mt-0.5 font-mono text-xs text-muted") { product.sku }
      end

      table.cell { number_to_currency(product.material_cost) }
    end
  end
end
