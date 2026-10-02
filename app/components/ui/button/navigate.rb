# frozen_string_literal: true

class Components::Ui::Button::Navigate < Components::Ui::Button::Base
  def initialize(url, **)
    @url = url
    super(**)
  end

  def view_template
    a(href: @url, **options) { render_content }
  end
end
