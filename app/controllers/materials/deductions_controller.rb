# frozen_string_literal: true

class Materials::DeductionsController < ApplicationController
  layout -> { turbo_frame_request? ? false : "minimal" }

  def new
    quantity_log = material.quantity_logs.new

    render Views::Materials::Deductions::New.new(material:, quantity_log:, notice: flash[:notice])
  end

  def create
    quantity_log = material.deduct(quantity_param, user: Current.user)

    if quantity_log.persisted?
      redirect_to deduct_path(material), notice: t(".success", quantity: quantity_log.quantity)
    else
      render Views::Materials::Deductions::New.new(material:, quantity_log:), status: :unprocessable_content
    end
  end

  private

  def quantity_param
    params.expect(material_quantity_log: [:quantity])[:quantity]
  end

  def material = @material ||= Material.find(params.expect(:material_id))
end
