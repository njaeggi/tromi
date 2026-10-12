# frozen_string_literal: true

class ApplicationController < ActionController::Base
  include Authentication

  allow_browser versions: :modern

  stale_when_importmap_changes

  layout -> { turbo_frame_request? ? false : "application" }

  private

  def record_notice(record, action)
    t("global.flash.#{action}", record: record.to_s)
  end
end
