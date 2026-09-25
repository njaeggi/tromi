# frozen_string_literal: true

class Components::Ui::Form::Field < Components::Base
  WRAPPER_CLASSES = "mb-4"
  LABEL_CLASSES = "block text-sm font-medium text-gray-700 mb-1"
  INPUT_CLASSES = "block w-full rounded-md border border-gray-300 px-3 py-2 text-sm focus:border-primary " \
                  "focus:ring-primary"
  ERROR_CLASSES = "mt-1 text-xs text-red-600"

  def initialize(form:, attribute:, label: nil, **html_options)
    @form = form
    @attribute = attribute
    @label = label
    @html_options = html_options
  end

  def view_template
    div(class: WRAPPER_CLASSES) do
      label(for: field_id, class: LABEL_CLASSES) { @label || default_label }
      render_input
      render_errors
    end
  end

  private

  def render_input
    raise NotImplementedError, "#{self.class} must implement #render_input"
  end

  def default_label
    @form.object.class.human_attribute_name(@attribute)
  end

  def field_id
    "#{@form.object_name}_#{@attribute}"
  end

  def errors
    @form.object.errors[@attribute]
  end

  def render_errors
    return if errors.empty?

    div(class: ERROR_CLASSES) { errors.join(", ") }
  end

  def input_classes
    [INPUT_CLASSES, @html_options[:class]].compact.join(" ")
  end
end
