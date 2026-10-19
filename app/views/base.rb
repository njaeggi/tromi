# frozen_string_literal: true

class Views::Base < Components::Base
  include Phlex::Rails::Helpers::Flash
  include Phlex::Rails::Helpers::TurboFrameTag

  register_value_helper :turbo_frame_request?

  def cache_store = Rails.cache

  def around_template(&)
    if render_layout?
      render(Components::Layout::Application.new(**layout_options)) { main_content(&) }
    else
      main_content(&)
    end
  end

  private

  def render_layout? = !turbo_frame_request?

  def layout_options = {}

  def main_content
    turbo_frame_tag "main_content", data: { turbo_action: "advance" } do
      render Components::Ui::Flash.new(alert: flash[:alert], notice: flash[:notice])
      yield
    end
  end
end
