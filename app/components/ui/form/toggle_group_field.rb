# frozen_string_literal: true

class Components::Ui::Form::ToggleGroupField < Components::Ui::Form::Field
  LEGEND_CLASSES = "mb-1.5"
  OPTIONS_CLASSES = "flex flex-wrap gap-2"
  OPTION_CLASSES = "input-field flex h-9 min-w-12 cursor-pointer items-center justify-center border-border px-3 " \
                   "text-sm hover:border-primary/25 " \
                   "peer-checked:border-primary peer-checked:bg-primary peer-checked:text-primary-foreground " \
                   "peer-focus-visible:ring-2 peer-focus-visible:ring-secondary/40"

  def initialize(options:, **)
    @options = options
    super(**)
  end

  private

  def render_label = nil

  def render_input
    fieldset do
      legend(class: [LABEL_CLASSES, LEGEND_CLASSES]) { render_label_text }
      div(class: OPTIONS_CLASSES) { @options.each { render_option(it) } }
    end
  end

  def render_option(option)
    radio_options = mix({ checked: option == selected, class: "peer sr-only" }, @html_options)

    label do
      @form.radio_button(@attribute, option, **radio_options)
      span(class: OPTION_CLASSES) { option }
    end
  end

  def selected = @form.object&.public_send(@attribute) || @options.first
end
