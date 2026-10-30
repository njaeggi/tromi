# frozen_string_literal: true

class Products::CareLabelsController < ApplicationController
  ORIENTATIONS = {
    "normal_normal" => { front_orientation: :normal, back_orientation: :normal },
    "normal_flipped" => { front_orientation: :normal, back_orientation: :flipped },
    "flipped_normal" => { front_orientation: :flipped, back_orientation: :normal },
    "flipped_flipped" => { front_orientation: :flipped, back_orientation: :flipped }
  }.freeze

  def show
    pdf = Pdfs::Products::CareLabel.new(product, size: size_param, **orientation_param)

    send_data pdf.render, type: "application/pdf",
                          disposition: "attachment",
                          filename: "#{product.sku}_care_label.pdf"
  end

  private

  def orientation_param
    ORIENTATIONS.fetch(params.expect(:orientation)) do
      raise ActionController::BadRequest, "Orientation doesn't exist"
    end
  end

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
