# frozen_string_literal: true

class ProductsController < ApplicationController
  def show
    render Views::Products::Show.new(product:)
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
      redirect_to collection_path(collection), notice: record_notice(product, :created)
    else
      render Views::Products::New.new(product:, materials:), status: :unprocessable_content
    end
  end

  def update
    if product.update(product_params)
      redirect_to collection_path(collection), notice: record_notice(product, :updated)
    else
      render Views::Products::Edit.new(product:, materials:), status: :unprocessable_content
    end
  end

  def destroy
    if product.destroy
      redirect_to collection_path(collection), notice: record_notice(product, :deleted), status: :see_other
    else
      redirect_to collection_path(collection), alert: product.errors.full_messages.to_sentence, status: :see_other
    end
  end

  private

  def product_params
    params.expect(product: [
                    :name, :sku, :sku_number, :line, :manufacturing_country, :care_instructions,
                    :washing, :bleaching, :tumble_drying, :ironing, :professional_cleaning, {
                      bill_of_materials_attributes: [
                        [:id, :material_id, :quantity, :position, :_destroy]
                      ]
                    }
                  ])
  end

  def collection = @collection ||= Collection.find(params.expect(:collection_id))

  def product
    @product ||= if params[:id]
                   collection.products.includes(bill_of_materials: :material).find(params.expect(:id))
                 else
                   collection.products.build
                 end
  end

  def materials = @materials ||= Material.order(:name)
end
