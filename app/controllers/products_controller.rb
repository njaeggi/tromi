# frozen_string_literal: true

class ProductsController < ApplicationController
  def index
    render Views::Products::Index.new(products:)
  end

  def new
    product.bill_of_materials.build
    render Views::Products::New.new(product:, materials:)
  end

  def edit
    render Views::Products::Edit.new(product:, materials:)
  end

  def create
    product.attributes = product_params

    if product.save
      redirect_to products_path
    else
      render Views::Products::New.new(product:, materials:), status: :unprocessable_content
    end
  end

  def update
    if product.update(product_params)
      redirect_to products_path
    else
      render Views::Products::Edit.new(product:, materials:), status: :unprocessable_content
    end
  end

  def destroy
    product.destroy
    redirect_to products_path
  end

  private

  def product_params
    params.expect(product: [:name, :sku, { bill_of_materials_attributes: [[:id, :material_id, :quantity, :_destroy]] }])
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
