# frozen_string_literal: true

class DashboardController < ApplicationController
  include PeriodSelectable

  def show
    if turbo_frame_request_id == Components::Dashboard::MonthOverview::FRAME_ID
      render Components::Dashboard::MonthOverview.new(month:, material_totals:)
    else
      render Views::Dashboard::Show.new(monthly_costs:, month:, material_totals:)
    end
  end

  private

  def material_totals = consumption_calculator.totals_by_material(month)

  def monthly_costs = consumption_calculator.totals_by_month(month.all_year)

  def consumption_calculator = @consumption_calculator ||= Materials::ConsumptionCalculator.new

  def month = @month ||= Date.new(selected_year || Date.current.year, selected_month || Date.current.month)
end
