# frozen_string_literal: true

class DashboardController < ApplicationController
  def show
    render Views::Dashboard::Show.new(
      monthly_costs: consumption_calculator.monthly_totals(
        Date.current.prev_month(11).beginning_of_month..Date.current
      ),
      month_cost: consumption_calculator.monthly_total(Date.current),
      recent_quantity_logs: recent_quantity_logs
    )
  end

  private

  def consumption_calculator = @consumption_calculator ||= Materials::ConsumptionCalculator.new

  def recent_quantity_logs
    Material::QuantityLog.includes(:material, :user)
                         .order(created_at: :desc)
                         .limit(10)
  end
end
