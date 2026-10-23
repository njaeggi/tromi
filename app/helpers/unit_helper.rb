# frozen_string_literal: true

module UnitHelper
  def human_unit(unit) = unit && t(unit, scope: "units")
end
