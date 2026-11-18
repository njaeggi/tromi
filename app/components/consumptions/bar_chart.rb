# frozen_string_literal: true

class Components::Consumptions::BarChart < Components::Base
  def initialize(months:)
    @months = months
  end

  def view_template
    Ui::BarChart(
      x_axis: formatted_months,
      y_axis: formatted_amount_points,
      data: data
    )
  end

  private

  def formatted_months = @months.map { l(it.date, format: "%b") }

  def formatted_amount_points
    Charts::AxisPointCalculator.new(max: @months.map(&:total).max).points.index_with do |axis_point|
      number_to_currency(axis_point, precision: 0)
    end
  end

  def data = @months.map { it.total.to_f }
end
