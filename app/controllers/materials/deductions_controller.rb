# frozen_string_literal: true

class Materials::DeductionsController < ApplicationController
  def new
    quantity_log = material.quantity_logs.new

    render Views::Materials::Deductions::New.new(material:, quantity_log:)
  end

  def create
    quantity_log = material.deduct(quantity_param, user: Current.user)

    if quantity_log.persisted?
      redirect_to material_deduct_path(material), notice: t(".success", quantity: quantity_log.quantity)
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
end
