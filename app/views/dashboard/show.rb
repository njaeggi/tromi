# frozen_string_literal: true

class Views::Dashboard::Show < Views::Base
  def view_template
    h1(class: "mb-6 text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }

    div(class: "flex flex-col gap-6") do
      render_stats
    end
  end

  private

  def render_stats
    div(class: "grid gap-4 sm:grid-cols-2 xl:grid-cols-4") do
      render_stat(:month_cost, number_to_currency(Material::QuantityLog.in_period(
        Time.zone.now.beginning_of_month,
        Time.zone.now
      ).sum(:total_cost).to_d))
      render_stat(:stock_value, number_to_currency(Material.stock_value))
    end
  end

  def render_stat(key, value)
    render Components::Ui::Card.new(title: t(".#{key}.title"), subtitle: t(".#{key}.subtitle")) do
      div(class: "text-2xl font-semibold tracking-tight text-primary") { value }
    end
  end
end
