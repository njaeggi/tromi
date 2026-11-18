# frozen_string_literal: true

class Materials::ConsumptionCalculator
  Month = Data.define(:date, :total)

  def monthly_totals(dates)
    sums = Material::QuantityLog.in_period(dates).group(local_month).sum(:total_cost)

    dates.step(1.month).map { Month.new(date: it, total: sums.fetch(it, 0).to_d) }
  end

  def monthly_total(date) = Material::QuantityLog.in_period(date.all_month).sum(:total_cost).to_d

  private

  def local_month
    Arel.sql(
      ActiveRecord::Base.sanitize_sql_array(
        ["DATE_TRUNC('month', created_at AT TIME ZONE 'UTC' AT TIME ZONE ?)::date", Time.zone.tzinfo.name]
      )
    )
  end
end
