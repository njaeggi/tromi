# frozen_string_literal: true

class Components::Ui::Form::Field < Components::Base
  WRAPPER_CLASSES = "flex flex-col gap-1.5"

  LABEL_CLASSES = "text-xs font-medium text-primary sm:text-sm"
  REQUIRED_CLASSES = "ml-0.5 text-red-600"

  INPUT_CLASSES = "input-field block w-full px-3 text-base text-primary sm:text-sm placeholder:text-muted/70 " \
                  "focus:outline-none focus:ring-4 disabled:cursor-not-allowed disabled:opacity-60"
  VALID_INPUT_CLASSES = "border-border hover:border-primary/25 focus:border-secondary focus:ring-secondary/10"
  INVALID_INPUT_CLASSES = "border-red-300 bg-red-50/40 focus:border-red-500 focus:ring-red-500/10"

  HINT_CLASSES = "text-xs text-muted"
  ERROR_CLASSES = "flex items-center gap-1 text-xs font-medium text-red-600"

  def initialize(form:, attribute:, label: nil, hint: nil, **html_options)
    @form = form
    @attribute = attribute
    @label = label
    @hint = hint
    @html_options = mix({ disabled: readonly? }, html_options)
  end

  def view_template
    div(class: WRAPPER_CLASSES) do
      render_label
      render_input
      render_hint
      render_errors
    end
  end

  private

  def render_input
    raise NotImplementedError, "#{self.class} must implement #render_input"
  end

  def render_label
    label(for: @form.field_id(@attribute), class: LABEL_CLASSES) do
      plain @label || default_label
      span(class: REQUIRED_CLASSES) { "*" } if required?
    end
  end

  def readonly?
    object = @form.object
    object&.persisted? && object.class.readonly_attributes.include?(@attribute.to_s)
  end

  def required? = @form.object&.required_attribute?(@attribute)

  def default_label
    @form.object ? @form.object.class.human_attribute_name(@attribute) : @attribute.to_s.humanize
  end

  def render_hint
    return unless @hint

    p(class: HINT_CLASSES) { @hint }
  end

  def errors
    @form.object ? @form.object.errors[@attribute] : []
  end

  def render_errors
    return if errors.empty?

    div(class: ERROR_CLASSES) do
      span(class: "size-3.5 shrink-0") { render PhlexIcons::Icon.new("circle-alert") }
      plain errors.join(", ")
    end
  end

  def input_options
    mix({ class: [INPUT_CLASSES, input_size_classes, validation_classes] }, @html_options)
  end

  def validation_classes
    errors.empty? ? VALID_INPUT_CLASSES : INVALID_INPUT_CLASSES
  end

  def input_size_classes = "h-9 sm:h-10"
end
