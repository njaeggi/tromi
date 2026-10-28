# frozen_string_literal: true

class Products::CareLabelsController < ApplicationController
  def show
    send_data Pdfs::Products::CareLabel.new(product).render, type: "application/pdf",
                                                             disposition: "attachment",
                                                             filename: "#{product.sku}_care_label.pdf"
  end

  private

  def product = @product ||= collection.products.find(params.expect(:product_id))

  def collection = @collection ||= Collection.find(params.expect(:collection_id))
end
