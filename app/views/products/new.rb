# frozen_string_literal: true

class Views::Products::New < Views::Base
  def initialize(product:, materials:)
    @product = product
    @materials = materials
  end

  def view_template
    Ui::PageHeader(
      title: t(".title"),
      back_path: collection_path(@product.collection),
      back_title: @product.collection.to_s
    )

    Products::Form(
      product: @product,
      materials: @materials,
      path: collection_products_path(@product.collection)
    )
  end
end
