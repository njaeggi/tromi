# frozen_string_literal: true

class Views::Dashboard::Show < Views::Base
  def initialize(monthly_costs:, month:, material_totals:)
    @monthly_costs = monthly_costs
    @month = month
    @material_totals = material_totals
  end

  def view_template
    Ui::PageHeader(title: t(".title"))

    div(class: "flex flex-col gap-6") do
      Ui::Card(title: t(".consumption_chart.title")) do
        Consumptions::BarChart(
          months: @monthly_costs,
          selected: @month,
          turbo_frame: Components::Dashboard::MonthOverview::FRAME_ID
        )
      end
      Dashboard::MonthOverview(month: @month, material_totals: @material_totals)
    end
  end
end
