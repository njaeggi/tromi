# frozen_string_literal: true

class Views::Dashboard::Show < Views::Base
  def initialize(monthly_costs:, month_cost:, recent_quantity_logs:)
    @monthly_costs = monthly_costs
    @month_cost = month_cost
    @recent_quantity_logs = recent_quantity_logs
  end

  def view_template
    Ui::PageHeader(title: t(".title"))

    div(class: "flex flex-col gap-6") do
      render_stats
      Ui::Card(title: t(".consumption_chart.title")) do
        Consumptions::BarChart(months: @monthly_costs)
      end
      render_recent_transactions
    end
  end

  private

  def render_recent_transactions
    section(class: "flex flex-col gap-3") do
      div(class: "flex items-center justify-between gap-4") do
        h2(class: "text-sm font-semibold text-primary") { t(".recent_transactions.title") }
        Ui::Button(href: quantity_logs_path, title: t(".recent_transactions.see_all"), variant: :plain)
      end

      Materials::QuantityLogsTable(quantity_logs: @recent_quantity_logs)
    end
  end

  def render_stats
    div(class: "grid gap-4 sm:grid-cols-2 xl:grid-cols-4") do
      render_stat(:month_cost, number_to_currency(@month_cost))
      render_stat(:stock_value, number_to_currency(Material.total_stock_value))
    end
  end

  def render_stat(key, value)
    Ui::Card(title: t(".#{key}.title"), subtitle: t(".#{key}.subtitle")) do
      div(class: "text-2xl font-semibold tracking-tight text-primary") { value }
    end
  end
end
