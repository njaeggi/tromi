# frozen_string_literal: true

class Components::Ui::BasicForm < Components::Base
  FIELDS_CLASSES = "flex flex-col gap-5"
  ACTIONS_CLASSES = "mt-6 flex items-center gap-2"

  def initialize(path:, model: false, **html_options)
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

  def fields(&)
    div(class: FIELDS_CLASSES, &)
  end

  def actions(&)
    div(class: ACTIONS_CLASSES, &)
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

  def email_field(attribute, **)
    field_for(Components::Ui::Form::EmailField, attribute, **)
  end

  def password_field(attribute, **)
    field_for(Components::Ui::Form::PasswordField, attribute, **)
  end

  def field_for(field_class, attribute, **)
    render field_class.new(form: @form, attribute:, **)
  end

  def cancel(title, href)
    render Components::Ui::Button::Navigate.new(href, title:, variant: :outline)
  end

  def submit(title, **)
    render Components::Ui::Button::Submit.new(title:, **)
  end
end
