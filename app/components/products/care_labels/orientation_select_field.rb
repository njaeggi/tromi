# frozen_string_literal: true

class Components::Products::CareLabels::OrientationSelectField < Components::Ui::Form::Field
  LEGEND_CLASSES = "mb-1.5"
  OPTIONS_CLASSES = "grid gap-2 sm:grid-cols-2"
  OPTION_CLASSES = "input-field flex h-full cursor-pointer items-center gap-3 border-border p-3 " \
                   "peer-not-checked:hover:border-primary/40 peer-checked:border-primary " \
                   "peer-checked:shadow-sm peer-focus-visible:ring-2 peer-focus-visible:ring-secondary/40"
  OPTION_TITLE_CLASSES = "font-semibold text-primary"
  OPTION_SUBTITLE_CLASSES = "text-xs text-muted"

  SIDE_CLASSES = "flex h-11 w-7 flex-col items-center justify-center gap-1 rounded-sm border-[1.5px]"
  SIDE_VARIANTS = {
    front: "border-primary text-primary",
    back: "border-dashed border-muted text-muted"
  }.freeze

  def initialize(select_options:, selected:, **)
    @select_options = select_options
    @selected = selected
    super(**)
  end

  private

  def render_wrapper(&)
    fieldset(class: WRAPPER_CLASSES, &)
  end

  def render_label
    legend(class: [LABEL_CLASSES, LEGEND_CLASSES]) { render_label_text }
  end

  def render_input
    div(class: OPTIONS_CLASSES) do
      @select_options.each do |layout_option, orientations|
        render_option(layout_option, **orientations)
      end
    end
  end

  def render_option(layout_option, front_orientation:, back_orientation:)
    label do
      render_radio_button(layout_option)

      div(class: OPTION_CLASSES) do
        div(class: "flex shrink-0 gap-1.5", aria: { hidden: true }) do
          render_card_explanation(:front, front_orientation)
          render_card_explanation(:back, back_orientation)
        end

        div do
          p(class: OPTION_TITLE_CLASSES) { t(".#{layout_option}.title") }
          p(class: OPTION_SUBTITLE_CLASSES) { t(".#{layout_option}.description") }
        end
      end
    end
  end

  def render_radio_button(layout_option)
    @form.radio_button(
      @attribute, 
      layout_option, 
      **mix({ checked: layout_option == @selected, class: "peer sr-only" }, @html_options)
    )
  end

  def render_card_explanation(care_label_section, orientation)
    div(class: [SIDE_CLASSES, SIDE_VARIANTS.fetch(care_label_section)]) do
      render PhlexIcons::Icon.new(
        "arrow-up", class: ["size-3.5", ("rotate-180" if orientation == :flipped)]
      )
      span(class: "text-[0.6rem] leading-none font-semibold") { t(".#{care_label_section}") }
    end
  end
end
