# frozen_string_literal: true

class Components::Products::BillOfMaterialsTable < Components::Base
  def initialize(bill_of_materials:)
    @bill_of_materials = bill_of_materials
  end

  def view_template
    Ui::Table(@bill_of_materials) do |table|
      table.column(t(".material")) { Ui::NameWithSku(it.material) }
      table.column(t(".composition")) { it.material_composition }
      table.column(t(".quantity")) { value_with_unit(it.quantity, it.material_quantity_unit) }
      table.column(t(".cost_per_unit")) { currency_per_unit(it.material_unit_cost, it.material_quantity_unit) }
      table.column(t(".cost")) { number_to_currency(it.cost) }
    end
  end
end
