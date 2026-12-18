# frozen_string_literal: true

class Components::Ui::Keypad < Components::Base
  DISPLAY_CLASSES = "rounded-corner p-4 sm:p-5"
  VALUE_CLASSES = "text-5xl font-semibold tabular-nums tracking-tight"
  KEYS_CLASSES = "grid grid-cols-3 gap-2"
  KEY_CLASSES = "rounded-corner h-14 text-lg font-medium active:bg-background"
  KEYS = ["1", "2", "3", "4", "5", "6", "7", "8", "9", ".", "0"].freeze
  SUBMIT_CLASSES = "h-12 w-full disabled:cursor-not-allowed disabled:opacity-50"

  # rubocop:disable-next Metrics/ParameterLists
  def initialize(model:, path:, attribute:, label:, unit:, submit:, **html_options)
    @model = model
    @path = path
    @attribute = attribute
    @label = label
    @unit = unit
    @submit = submit
    @html_options = html_options
  end

  def view_template
    Ui::Form(model: @model, path: @path, **mix({ data: { controller: "keypad" } }, @html_options)) do |form|
      form.hidden_field @attribute, value:, data: { keypad_target: "input" }

      render_display
      render_keys
      form.submit @submit, class: SUBMIT_CLASSES, disabled: value == "0", data: { keypad_target: "submit" }
    end
  end

  private

  def render_display
    div(class: DISPLAY_CLASSES) do
      div(class: "text-xs text-muted") { @label }
      div(class: "mt-1 flex items-baseline gap-2") do
        span(class: VALUE_CLASSES, data: { keypad_target: "display" }) { value }
        span(class: "text-xl text-muted") { @unit }
      end
    end
  end

  def render_keys
    div(class: KEYS_CLASSES) do
      KEYS.each { render_key(it) }
      render_delete_key
    end
  end

  def render_key(key)
    button(type: "button", class: KEY_CLASSES, data: { action: "keypad#press", keypad_key_param: key }) { key }
  end

  def render_delete_key
    button(type: "button", class: KEY_CLASSES, data: { action: "keypad#delete" }) do
      render PhlexIcons::Icon.new("delete", class: "mx-auto size-5")
    end
  end

  def value = @value ||= number_with_precision(@model.public_send(@attribute) || 0, strip_insignificant_zeros: true)
end
