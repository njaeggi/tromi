# frozen_string_literal: true

class Components::Ui::Form::SelectField < Components::Ui::Form::Field
  def initialize(choices:, **)
    @choices = choices
    super(**)
  end

  private

  def render_input
    @form.select(@attribute, @choices, { include_blank: t(".placeholder") }, **@html_options, class: input_classes)
  end
end
