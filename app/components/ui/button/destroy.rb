# frozen_string_literal: true

class Components::Ui::Button::Destroy < Components::Ui::Button::Action
  def initialize(url, **)
    super(url, icon: "trash-2", method: :delete, variant: :outline, **)
  end

  private

  def options
    super.deep_merge(data: { turbo_confirm: t(".confirm") })
  end
end
