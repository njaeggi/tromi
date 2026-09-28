# frozen_string_literal: true

class MaterialsController < ApplicationController
  def index
    render Views::Materials::Index.new(materials:)
  end

  def new
    render Views::Materials::New.new(material:)
  end

  def edit
    render Views::Materials::Edit.new(material:)
  end

  def create
    material.attributes = material_params

    if material.save
      redirect_to materials_path
    else
      render Views::Materials::New.new(material:), status: :unprocessable_content
    end
  end

  def update
    if material.update(material_params)
      redirect_to materials_path
    else
      render Views::Materials::Edit.new(material:), status: :unprocessable_content
    end
  end

  def destroy
    material.destroy
    redirect_to materials_path
  end

  private

  def build_material
    type = params[:type] || params.dig(:material, :type)

    raise ActionController::BadRequest, "Material type doesn't exist" unless Material::TYPES.include?(type)

    type.constantize.new
  end

  def material_params
    params.fetch(:material, {}).permit(
      :name, :sku, :quantity, :unit_cost, :composition, :weight, :width
    )
  end

  def material = @material ||= params[:id] ? Material.find(params.expect(:id)) : build_material

  def materials = @materials ||= Material.order(:name)
end
