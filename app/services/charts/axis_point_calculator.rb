# frozen_string_literal: true

# Basically implements the Nice Numbers algorithm
# https://wiki.tcl-lang.org/page/Nice+Numbers
class Charts::AxisPointCalculator
  NICE_STEPS = ["1", "2", "2.5", "5", "10"].map { BigDecimal(it) }.freeze

  def initialize(max:, axis_points_count: 4)
    @max = max.to_d
    @axis_points_count = axis_points_count
  end

  def points = Array.new(@axis_points_count) { step * it }

  private

  def step
    rough_step = @max / (@axis_points_count - 1)
    return BigDecimal(1) unless rough_step.positive?

    magnitude = BigDecimal(10)**rough_step.exponent.pred
    NICE_STEPS.map { it * magnitude }.find { it >= rough_step }
  end
end
