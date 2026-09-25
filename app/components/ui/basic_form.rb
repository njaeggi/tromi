# frozen_string_literal: true

class Components::Ui::BasicForm < Components::Base
  SUBMIT_CLASSES = "inline-flex items-center justify-center gap-1.5 text-sm rounded-md border-0 px-4 " \
                   "py-2 cursor-pointer transition-colors bg-primary text-secondary hover:bg-primary/90"

  def initialize(model:, path:, **html_options)
    @model = model
    @path = path
    @html_options = html_options
  end

  def view_template
    form_with model: @model, url: @path, **@html_options do |form|
      @form = form
      yield self
    end
  end

  def hidden_field(attribute, **)
    @form.hidden_field(attribute, **)
  end

  def text_field(attribute, **)
    field_for(Components::Ui::Form::TextField, attribute, **)
  end

  def number_field(attribute, **)
    field_for(Components::Ui::Form::NumberField, attribute, **)
  end

  def field_for(field_class, attribute, **)
    render field_class.new(form: @form, attribute:, **)
  end

  def submit(title)
    button(type: "submit", class: SUBMIT_CLASSES) { title }
  end
end
