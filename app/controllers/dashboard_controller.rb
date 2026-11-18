# frozen_string_literal: true

class DashboardController < ApplicationController
  def show
    render Views::Dashboard::Show.new(
      monthly_costs: consumption_calculator.monthly_totals(
        Date.current.prev_month(11).beginning_of_month..Date.current
      ),
      month_cost: consumption_calculator.monthly_total(Date.current)
    )
  end

  private

  def consumption_calculator = @consumption_calculator ||= Materials::ConsumptionCalculator.new
end
