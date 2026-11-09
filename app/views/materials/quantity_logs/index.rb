# frozen_string_literal: true

class Views::Materials::QuantityLogs::Index < Views::Base
  def initialize(quantity_logs:, pagination: nil)
    @quantity_logs = quantity_logs
    @pagination = pagination
  end

  def view_template
    Ui::PageHeader(title: t(".title"))

    Materials::QuantityLogsTable(quantity_logs: @quantity_logs, pagination: @pagination)
  end
end
