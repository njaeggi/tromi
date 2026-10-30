# frozen_string_literal: true

class Components::Ui::Form::Field < Components::Base
  WRAPPER_CLASSES = "flex flex-col gap-1.5"

  LABEL_CLASSES = "text-xs font-medium text-primary sm:text-sm"
  REQUIRED_CLASSES = "ml-0.5 text-red-600"

  INPUT_CLASSES = "block w-full px-3 text-base text-primary sm:text-sm placeholder:text-muted/70 " \
                  "focus:outline-none disabled:cursor-not-allowed"
  FRAME_CLASSES = "input-field focus-within:ring-4 disabled:opacity-60 has-disabled:opacity-60"
  VALID_INPUT_CLASSES = "border-border hover:border-primary/25 focus-within:border-secondary " \
                        "focus-within:ring-secondary/10"
  INVALID_INPUT_CLASSES = "border-red-300 bg-red-50/40 focus-within:border-red-500 focus-within:ring-red-500/10"

  ADDON_WRAPPER_CLASSES = "flex overflow-hidden"
  ADDON_INPUT_CLASSES = "min-w-0 flex-1"
  ADDON_CLASSES = "flex shrink-0 items-center bg-background/60 px-3 text-sm text-muted select-none"

  HINT_CLASSES = "text-xs text-muted"
  ERROR_CLASSES = "flex items-center gap-1 text-xs font-medium text-red-600"

  # rubocop:disable-next Metrics/ParameterLists
  def initialize(form:, attribute:, label: nil, hint: nil, prefix: nil, suffix: nil, **html_options)
    @form = form
    @attribute = attribute
    @label = label
    @hint = hint
    @prefix = prefix
    @suffix = suffix
    @html_options = mix({ disabled: readonly? }, html_options)
  end

  def view_template
    render_wrapper do
      render_label
      render_control
      render_hint
      render_errors
    end
  end

  private

  def render_wrapper(&)
    div(class: WRAPPER_CLASSES, &)
  end

  def render_input
    raise NotImplementedError, "#{self.class} must implement #render_input"
  end

  def render_control
    return render_input unless addons?

    div(class: [ADDON_WRAPPER_CLASSES, input_size_classes, frame_classes]) do
      render_addon(@prefix)
      render_input
      render_addon(@suffix)
    end
  end

  def render_addon(text)
    return unless text

    span(class: ADDON_CLASSES) { text }
  end

  def addons? = @prefix || @suffix

  def render_label
    label(for: @form.field_id(@attribute), class: LABEL_CLASSES) { render_label_text }
  end

  def render_label_text
    plain @label || default_label
    span(class: REQUIRED_CLASSES) { "*" } if required?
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
    classes = addons? ? ADDON_INPUT_CLASSES : [input_size_classes, frame_classes]
    mix({ class: [INPUT_CLASSES, classes] }, @html_options)
  end

  def frame_classes = [FRAME_CLASSES, validation_classes]

  def validation_classes
    errors.empty? ? VALID_INPUT_CLASSES : INVALID_INPUT_CLASSES
  end

  def input_size_classes = "h-9 sm:h-10"
end
