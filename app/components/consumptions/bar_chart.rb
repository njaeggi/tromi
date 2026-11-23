# frozen_string_literal: true

class Components::Consumptions::BarChart < Components::Base
  def initialize(months:, selected:, turbo_frame: nil)
    @months = months
    @selected = selected
    @turbo_frame = turbo_frame
  end

  def view_template
    Ui::BarChart(
      x_axis: formatted_months,
      y_axis: formatted_amount_points,
      data: data,
      links: links,
      selected: @months.index { it.date == @selected },
      turbo_frame: @turbo_frame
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

  def links = @months.map { root_path(year: it.date.year, month: it.date.month) }
end
