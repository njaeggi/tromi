# frozen_string_literal: true

class Components::Ui::Button::Submit < Components::Ui::Button::Base
  def view_template
    button(type: "submit", **options) { render_content }
  end
end
