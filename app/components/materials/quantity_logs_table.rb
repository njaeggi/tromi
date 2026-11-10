# frozen_string_literal: true

class Components::Materials::QuantityLogsTable < Components::Base
  def initialize(quantity_logs:, pagination: nil, current_order: nil)
    @quantity_logs = quantity_logs
    @pagination = pagination
    @current_order = current_order
  end

  def view_template
    Ui::Table(@quantity_logs, pagination: @pagination, current_order: @current_order) do |table|
      table.column(t(".date"), order_key: :date) { l(it.created_at, format: :short) }
      table.column(t(".material")) { Ui::NameWithSku(it.material) }
      table.column(t(".quantity"), order_key: :quantity) { value_with_unit(it.quantity, it.material.quantity_unit) }
      table.column(t(".total_cost"), order_key: :total_cost) { number_to_currency(it.total_cost) }
      table.column(t(".user")) { it.user.email_address }
    end
  end
end
