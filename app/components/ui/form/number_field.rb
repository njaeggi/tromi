# frozen_string_literal: true

class Components::Ui::Form::NumberField < Components::Ui::Form::Field
  private

  def render_input
    @form.number_field(@attribute, **input_options)
  end
end
