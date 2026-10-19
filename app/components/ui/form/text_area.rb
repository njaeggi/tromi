# frozen_string_literal: true

class Components::Ui::Form::TextArea < Components::Ui::Form::Field
  private

  def render_input
    @form.text_area(@attribute, rows: 4, **@html_options, class: input_classes)
  end

  def input_size_classes = "py-2"
end
