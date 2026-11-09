# frozen_string_literal: true

class Components::Materials::QuantityLogsTable < Components::Base
  def initialize(quantity_logs:, pagination: nil)
    @quantity_logs = quantity_logs
    @pagination = pagination
  end

  def view_template
    Ui::Table(@quantity_logs, pagination: @pagination) do |table|
      table.column(t(".date")) { l(it.created_at, format: :short) }
      table.column(t(".material")) { Ui::NameWithSku(it.material) }
      table.column(t(".quantity")) { value_with_unit(it.quantity, it.material.quantity_unit) }
      table.column(t(".total_cost")) { number_to_currency(it.total_cost) }
      table.column(t(".user")) { it.user.email_address }
    end
  end
end
