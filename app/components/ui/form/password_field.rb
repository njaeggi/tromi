# frozen_string_literal: true

class Components::Ui::Form::PasswordField < Components::Ui::Form::Field
  private

  def render_input
    @form.password_field(@attribute, **@html_options, class: input_classes)
  end
end
