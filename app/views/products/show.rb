# frozen_string_literal: true

class Views::Products::Show < Views::Base
  TABLE_HEADERS = [
    "views.products.show.table.material",
    "views.products.show.table.quantity",
    "views.products.show.table.cost_per_unit",
    "views.products.show.table.cost"
  ].freeze

  def initialize(product:)
    @product = product
  end

  def view_template
    div(class: "mb-6") do
      render Components::Ui::Button::Back.new(products_path, title: t("layout.left_nav.products"), class: "mb-2")
      h1(class: "text-2xl font-semibold tracking-tight") { @product.name }
      p(class: "mt-0.5 font-mono text-xs text-muted") { @product.sku }
    end
  end
end
