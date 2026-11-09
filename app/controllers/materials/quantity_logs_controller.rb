# frozen_string_literal: true

class Materials::QuantityLogsController < ApplicationController
  include Pagy::Method
  include TableRendering

  def index
    render_page_or_table Views::Materials::QuantityLogs::Index.new(quantity_logs:, pagination:),
                         Components::Materials::QuantityLogsTable.new(quantity_logs:, pagination:)
  end

  private

  def pagination = paginated_quantity_logs.first

  def quantity_logs = paginated_quantity_logs.last

  def paginated_quantity_logs
    @paginated_quantity_logs ||= pagy(
      Material::QuantityLog.includes(:material, :user).order(created_at: :desc, id: :desc)
    )
  end
end
