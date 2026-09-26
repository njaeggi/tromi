# frozen_string_literal: true

class Components::Ui::Form::EmailField < Components::Ui::Form::Field
  private

  def render_input
    @form.email_field(@attribute, **@html_options, class: input_classes)
  end
end
