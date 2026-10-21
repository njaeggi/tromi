# frozen_string_literal: true

class Components::Ui::Form::TextField < Components::Ui::Form::Field
  private

  def render_input
    @form.text_field(@attribute, **input_options)
  end
end
