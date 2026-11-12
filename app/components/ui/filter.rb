# frozen_string_literal: true

class Components::Ui::Filter < Components::Base
  WRAPPER_CLASSES = "flex flex-col gap-1.5"
  LABEL_CLASSES = "text-xs font-medium text-primary sm:text-sm"

  def initialize(key:, label: nil, value: nil)
    @key = key
    @label = label
    @value = value
  end

  def view_template
    div(class: WRAPPER_CLASSES) do
      p(class: LABEL_CLASSES) { @label } if @label
      render_input
    end
  end

  private

  def render_input
    raise NotImplementedError, "#{self.class} must implement #render_input"
  end
end
