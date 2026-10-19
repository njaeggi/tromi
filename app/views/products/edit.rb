# frozen_string_literal: true

class Views::Products::Edit < Views::Base
  def initialize(product:, materials:)
    @product = product
    @materials = materials
  end

  def view_template
    div(class: "mb-6") do
      Ui::Button::Back(products_path, title: t("layout.menu.products"), class: "mb-2")
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }
    end

    Products::Form(
      product: @product,
      materials: @materials,
      path: product_path(@product)
    )
  end
end
