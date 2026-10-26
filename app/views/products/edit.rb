# frozen_string_literal: true

class Views::Products::Edit < Views::Base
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
      path: collection_product_path(@product.collection, @product)
    )
  end
end
