# frozen_string_literal: true

class Components::Ui::Button::Edit < Components::Ui::Button::Navigate
  def initialize(url, **)
    super(url, icon: "pencil", variant: :outline, **)
  end
end
