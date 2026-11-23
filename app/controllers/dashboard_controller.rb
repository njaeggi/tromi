# frozen_string_literal: true

class DashboardController < ApplicationController
  include PeriodSelectable

  def show
    render Views::Dashboard::Show.new(
      monthly_costs: consumption_calculator.monthly_totals(month.all_year),
      month_cost: consumption_calculator.monthly_total(month)
    )
  end

  private

  def consumption_calculator = @consumption_calculator ||= Materials::ConsumptionCalculator.new

  def month = @month ||= Date.new(selected_year || Date.current.year, selected_month || Date.current.month)
end
