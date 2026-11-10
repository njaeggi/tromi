# frozen_string_literal: true

class Materials::QuantityLogsController < ApplicationController
  include Pagy::Method
  include Orderable
  include TableRendering

  orderable_by date: :created_at, quantity: :quantity, total_cost: :total_cost, default: [:date, :desc]

  def index
    render_page_or_table Views::Materials::QuantityLogs::Index.new(quantity_logs:, pagination:, current_order:),
                         Components::Materials::QuantityLogsTable.new(quantity_logs:, pagination:, current_order:)
  end

  private

  def pagination = paginated_quantity_logs.first

  def quantity_logs = paginated_quantity_logs.last

  def paginated_quantity_logs
    @paginated_quantity_logs ||= pagy(ordered(Material::QuantityLog.includes(:material, :user)))
  end
end
