# frozen_string_literal: true

class Products::CareLabelsController < ApplicationController
  def show
    send_data Pdfs::Products::CareLabel.new(product, size: size_param).render, type: "application/pdf",
                                                                               disposition: "attachment",
                                                                               filename: "#{product.sku}_care_label.pdf"
  end

  private

  def size_param
    size_param = params.expect(:size)
    raise ActionController::BadRequest, "Size doesn't exist" unless Product::SIZES.include?(size_param)

    size_param
  end

  def product
    @product ||= collection.products.includes(bill_of_materials: :material).find(params.expect(:product_id))
  end

  def collection = @collection ||= Collection.find(params.expect(:collection_id))
end
