# frozen_string_literal: true

class Materials::DeductionsController < ApplicationController
  def show
    render Views::Materials::Deductions::Show.new(material:, quantity_log:)
  end

  def new
    render Views::Materials::Deductions::New.new(material:, quantity_log:)
  end

  def create
    @quantity_log = material.deduct(quantity_param, user: Current.user)

    if quantity_log.persisted?
      redirect_to material_deduction_path(material, quantity_log)
    else
      flash.now[:alert] = quantity_log.errors.full_messages.to_sentence
      render Views::Materials::Deductions::New.new(material:, quantity_log:), status: :unprocessable_content
    end
  end

  private

  def quantity_param
    params.expect(material_quantity_log: [:quantity])[:quantity]
  end

  def material = @material ||= Material.find(params.expect(:material_id))

  def quantity_log = @quantity_log ||= params[:id] ? find_quantity_log : material.quantity_logs.new

  def find_quantity_log = material.quantity_logs.includes(:user).find(params.expect(:id))
end
