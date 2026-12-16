# frozen_string_literal: true

class Materials::ConsumptionCalculator
  Month = Data.define(:date, :total)
  MaterialTotal = Data.define(:material, :quantity, :total)

  CONSUMED_QUANTITY = "SUM(material_quantity_logs.quantity) AS consumed_quantity"
  CONSUMED_COST = "SUM(material_quantity_logs.total_cost) AS consumed_cost"
  LOCAL_MONTH = "DATE_TRUNC('month', created_at AT TIME ZONE 'UTC' AT TIME ZONE ?)::date"

  def totals_by_month(period)
    costs = logs_in(period).group(local_month).sum(:total_cost)

    period.step(1.month).map { Month.new(date: it, total: costs.fetch(it, 0).to_d) }
  end

  def totals_by_material(month)
    Material.joins(:quantity_logs)
            .merge(logs_in(month.all_month))
            .select("materials.*", CONSUMED_QUANTITY, CONSUMED_COST)
            .group(:id)
            .order(consumed_cost: :desc)
            .map { MaterialTotal.new(material: it, quantity: it.consumed_quantity, total: it.consumed_cost) }
  end

  private

  def logs_in(period) = Material::QuantityLog.in_period(period)

  # Months are cut in the app's time zone, a log at 00:30 local time on the 1st belongs to that month
  def local_month = Arel.sql(Material::QuantityLog.sanitize_sql_array([LOCAL_MONTH, Time.zone.tzinfo.name]))
end
