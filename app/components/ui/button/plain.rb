# frozen_string_literal: true

class Components::Ui::Button::Plain < Components::Ui::Button::Base
  def view_template
    button(type: "button", **options) { render_content }
  end
end
