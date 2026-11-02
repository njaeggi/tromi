# frozen_string_literal: true

class Components::Ui::LabeledAttribute < Components::Base
  # If there is some global value always displayed as the same we can add it here
  # this simplifies every call of this component by moving the translation
  # into here.
  VALUE_TRANSLATION_KEYS = {
    true => "global.yes",
    false => "global.no",
    nil => "global.unknown",
    "" => "global.unknown"
  }.freeze

  def initialize(label:, value:, **html_options)
    @label = label
    @value = value
    @html_options = html_options
  end

  def view_template
    div(**mix({ class: "flex flex-col gap-0.5" }, @html_options)) do
      div(class: "text-xs text-muted") { @label }
      div(class: "text-sm text-primary") do
        if VALUE_TRANSLATION_KEYS.key?(@value)
          plain t(VALUE_TRANSLATION_KEYS.fetch(@value))
        elsif block_given?
          yield(@value)
        else
          plain @value.to_s
        end
      end
    end
  end
end
