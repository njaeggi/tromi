# frozen_string_literal: true

module PeriodSelectable
  YEARS = 1..9999
  MONTHS = 1..12

  private

  def selected_year = period_param(:year, YEARS)

  def selected_month = period_param(:month, MONTHS)

  def period_param(key, range)
    value = params[key].to_i
    value if range.cover?(value)
  end
end
