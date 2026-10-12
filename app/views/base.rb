# frozen_string_literal: true

class Views::Base < Components::Base
  include Phlex::Rails::Helpers::Flash
  include Phlex::Rails::Helpers::TurboFrameTag

  def cache_store = Rails.cache

  def around_template
    turbo_frame_tag "main_content", data: { turbo_action: "advance" } do
      render Components::Ui::Flash.new(alert: flash[:alert], notice: flash[:notice])
      super
    end
  end
end
