# frozen_string_literal: true

class ApplicationController < ActionController::Base
  include Authentication

  allow_browser versions: :modern

  stale_when_importmap_changes

  # Phlex views render their own layout, see Views::Base#around_template
  layout false

  private

  def record_notice(record, action)
    t("global.flash.#{action}", record: record.to_s)
  end
end
