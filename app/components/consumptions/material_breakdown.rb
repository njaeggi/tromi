# frozen_string_literal: true

class Components::Consumptions::MaterialBreakdown < Components::Base
  def initialize(materials:)
    @materials = materials
  end

  def view_template
    Ui::Card(title: t(".title")) do
      Ui::DonutChart(
        @materials,
        value: :total,
        center_label: t(".total"),
        center_value: number_to_currency(@materials.sum(&:total)),
        other_label: t(".other")
      ) do |chart|
        chart.column(t(".material")) { Ui::NameWithSku(it.material) }
        chart.column(t(".used"), class: "text-right") { value_with_unit(it.quantity, it.material.quantity_unit) }
        chart.column(t(".cost"), class: "text-right") { number_to_currency(it.total) }
      end
    end
  end
end
