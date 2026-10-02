# frozen_string_literal: true

class Components::Ui::Button::Back < Components::Ui::Button::Navigate
  def initialize(url, **)
    super(url, icon: "arrow-left", variant: :plain, **)
  end
end
