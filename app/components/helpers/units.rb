# frozen_string_literal: true

module Components::Helpers::Units
  def value_with_unit(value, unit)
    plain number_with_precision(value, strip_insignificant_zeros: true)
    unit_suffix(human_unit(unit))
  end

  def currency_per_unit(amount, unit)
    plain number_to_currency(amount)
    unit_suffix(unit && "/#{human_unit(unit)}")
  end

  private

  def unit_suffix(label)
    return unless label

    whitespace
    span(class: "text-muted text-sm font-normal") { label }
  end
end
