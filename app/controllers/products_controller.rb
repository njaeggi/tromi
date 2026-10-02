# frozen_string_literal: true

class ProductsController < ApplicationController
  def index
    render Views::Products::Index.new(products:)
  end

  def show
    render Views::Products::Show.new(product:)
  end

  def new
    product.bill_of_materials.build
    render Views::Products::New.new(product:, materials:)
  end

  def create
    product.attributes = product_params

    if product.save
      redirect_to product_path(product)
    else
      render Views::Products::New.new(product:, materials:), status: :unprocessable_content
    end
  end

  private

  def product_params
    params.expect(product: [:name, :sku, { bill_of_materials_attributes: [[:material_id, :quantity]] }])
  end

  def product
    @product ||= if params[:id]
                   Product.includes(bill_of_materials: :material).find(params.expect(:id))
                 else
                   Product.new
                 end
  end

  def products = @products ||= Product.includes(bill_of_materials: :material).order(:name)

  def materials = @materials ||= Material.order(:name)
end
