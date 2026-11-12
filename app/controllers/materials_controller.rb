# frozen_string_literal: true

class MaterialsController < ApplicationController
  include Orderable
  include Filterable
  include TableRendering

  orderable_by name: :name, quantity: :quantity, unit_cost: :unit_cost, default: [:name, :asc]
  filterable_by type: Filterable::Choice.new(Material::TYPES)

  def index
    render_page_or_table Views::Materials::Index.new(materials:, current_order:, current_filters:),
                         Components::Materials::Table.new(materials:, current_order:, current_filters:)
  end

  def show
    render Views::Materials::Show.new(material:)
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
      redirect_to material_path(material), notice: record_notice(material, :created)
    else
      render Views::Materials::New.new(material:), status: :unprocessable_content
    end
  end

  def update
    if material.update(material_params)
      redirect_to material_path(material), notice: record_notice(material, :updated)
    else
      render Views::Materials::Edit.new(material:), status: :unprocessable_content
    end
  end

  def destroy
    if material.destroy
      redirect_to materials_path, notice: record_notice(material, :deleted), status: :see_other
    else
      redirect_to materials_path, alert: material.errors.full_messages.to_sentence, status: :see_other
    end
  end

  private

  def build_material
    type = params[:type] || params.dig(:material, :type)

    raise ActionController::BadRequest, "Material type doesn't exist" unless Material::TYPES.include?(type)

    type.constantize.new
  end

  def material_params
    permitted = [
      :name, :sku, :quantity, :composition, :animal_origin, :width, :weight, :size,
      :manufacturer, :supplier, :supplier_sku, :country_of_origin, :moq
    ]
    permitted << :unit_cost if material.new_record?
    params.expect(material: permitted)
  end

  def material = @material ||= params[:id] ? Material.find(params.expect(:id)) : build_material

  def materials = @materials ||= ordered(filtered(Material.all))
end
