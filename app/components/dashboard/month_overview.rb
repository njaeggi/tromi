# frozen_string_literal: true

class Components::Dashboard::MonthOverview < Components::Base
  include Phlex::Rails::Helpers::TurboFrameTag

  FRAME_ID = "month_overview"

  def initialize(month:, material_totals:)
    @month = month
    @material_totals = material_totals
  end

  def view_template
    turbo_frame_tag(FRAME_ID, class: "flex flex-col gap-6", data: { turbo_action: "advance" }) do
      render_navigation
      Consumptions::MaterialBreakdown(materials: @material_totals)
    end
  end

  private

  def render_navigation
    Ui::PeriodNavigation(
      title: month_title,
      subtitle: date_range,
      previous_path: month_path(@month.prev_month),
      next_path: month_path(@month.next_month)
    )
  end

  def month_title = l(@month, format: "%B %Y")

  def date_range = t(".range", from: l(@month, format: "%-d"), to: l(@month.end_of_month, format: "%-d %b %Y"))

  def month_path(month) = root_path(year: month.year, month: month.month)
end
