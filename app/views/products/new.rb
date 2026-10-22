# frozen_string_literal: true

class Views::Products::New < Views::Base
  def initialize(product:, materials:)
    @product = product
    @materials = materials
  end

  def view_template
    div(class: "mb-6") do
      Ui::Button::Back(collection_path(@product.collection), title: @product.collection.to_s, class: "mb-2")
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }
    end

    Products::Form(
      product: @product,
      materials: @materials,
      path: collection_products_path(@product.collection)
    )
  end
end
