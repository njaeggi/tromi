# frozen_string_literal: true

class Components::Ui::Button::Action < Components::Ui::Button::Base
  def initialize(url, **)
    @url = url
    super(**)
  end

  def view_template
    button_to(@url, **options) { render_content }
  end
end
