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
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }

      render Components::Ui::Button::Navigate.new(new_product_path, title: t("global.new"), icon: "plus")
    end

    render_table
  end

  private

  def render_table
    render Components::Ui::CrudTable.new(@products, table_headers: TABLE_HEADERS,
                                                    action_header: true) do |product, table|
      table.cell do
        div(class: "font-medium") { product.name }
        div(class: "mt-0.5 font-mono text-xs text-muted") { product.sku }
      end

      table.cell { number_to_currency(product.material_cost) }

      table.actions_cell do
        render Components::Ui::Button::Edit.new(edit_product_path(product))
        render Components::Ui::Button::Destroy.new(product_path(product))
      end
    end
  end
end
