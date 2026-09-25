# frozen_string_literal: true

class Components::Ui::Form::TextField < Components::Ui::Form::Field
  private

  def render_input
    @form.text_field(@attribute, **@html_options, class: input_classes)
  end
end
