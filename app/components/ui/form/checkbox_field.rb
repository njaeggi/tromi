# frozen_string_literal: true

class Components::Ui::Form::CheckboxField < Components::Ui::Form::Field
  CONTROL_CLASSES = "flex w-fit cursor-pointer items-center gap-2 has-disabled:cursor-not-allowed " \
                    "has-disabled:opacity-60"
  CHECKBOX_CLASSES = "focus-ring size-4 shrink-0 cursor-pointer rounded accent-primary " \
                     "disabled:cursor-not-allowed"

  private

  # Checkbox labels are rendered next to the checkbox instead of above it
  # we render label text inside render_input in this case
  def render_label; end

  def render_input
    label(class: [CONTROL_CLASSES, LABEL_CLASSES]) do
      @form.checkbox(@attribute, **mix({ class: CHECKBOX_CLASSES }, @html_options))
      span { render_label_text }
    end
  end
end
