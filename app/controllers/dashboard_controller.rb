# frozen_string_literal: true

class DashboardController < ApplicationController
  include PeriodSelectable

  def show
    if turbo_frame_request_id == Components::Dashboard::MonthOverview::FRAME_ID
      render Components::Dashboard::MonthOverview.new(month_cost:)
    else
      render Views::Dashboard::Show.new(monthly_costs:, month:, month_cost:)
    end
  end

  private

  def monthly_costs = consumption_calculator.monthly_totals(month.all_year)

  def month_cost = consumption_calculator.monthly_total(month)

  def consumption_calculator = @consumption_calculator ||= Materials::ConsumptionCalculator.new

  def month = @month ||= Date.new(selected_year || Date.current.year, selected_month || Date.current.month)
end
