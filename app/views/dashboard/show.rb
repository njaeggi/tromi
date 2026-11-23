# frozen_string_literal: true

class Views::Dashboard::Show < Views::Base
  def initialize(monthly_costs:, month:, month_cost:)
    @monthly_costs = monthly_costs
    @month = month
    @month_cost = month_cost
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
      Dashboard::MonthOverview(month_cost: @month_cost)
    end
  end
end
