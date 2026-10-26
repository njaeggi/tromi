# frozen_string_literal: true

class Components::Ui::LabeledAttribute < Components::Base
  def initialize(label:, value:, **html_options)
    @label = label
    @value = value
    @html_options = html_options
  end

  def view_template
    div(**mix({ class: "flex flex-col gap-0.5" }, @html_options)) do
      div(class: "text-xs text-muted") { @label }
      div(class: "text-sm text-primary") do
        if @value.blank?
          plain "–"
        elsif block_given?
          yield(@value)
        else
          plain @value.to_s
        end
      end
    end
  end
end
