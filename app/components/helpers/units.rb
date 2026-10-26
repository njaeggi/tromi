# frozen_string_literal: true

module Components::Helpers::Units
  def value_with_unit(value, unit)
    plain number_with_precision(value, strip_insignificant_zeros: true)
    return unless unit

    whitespace
    span(class: "text-muted text-sm font-normal") { human_unit(unit) }
  end
end
