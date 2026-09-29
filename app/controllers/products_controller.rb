# frozen_string_literal: true

class ProductsController < ApplicationController
  def index
    render Views::Products::Index.new(products:)
  end

  def show
    render Views::Products::Show.new(product:)
  end

  private

  def product = @product ||= Product.includes(bill_of_materials: :material).find(params.expect(:id))

  def products = @products ||= Product.includes(bill_of_materials: :material).order(:name)
end
