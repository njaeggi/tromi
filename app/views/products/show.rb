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
      a(href: products_path, class: "mb-2 inline-flex items-center gap-1 text-sm text-muted " \
                                    "transition-colors hover:text-primary") do
        span(class: "size-4") { render PhlexIcons::Icon.new("arrow-left") }
        plain t("layout.left_nav.products")
      end
      h1(class: "text-2xl font-semibold tracking-tight") { @product.name }
      p(class: "mt-0.5 font-mono text-xs text-muted") { @product.sku }
    end
  end
end
