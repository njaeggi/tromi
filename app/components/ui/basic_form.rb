# frozen_string_literal: true

class Components::Ui::BasicForm < Components::Base
  CANCEL_CLASSES = [
    Components::Ui::ActionButton::BASE_CLASSES,
    Components::Ui::ActionButton::VARIANTS[:outline]
  ].join(" ").freeze
  SUBMIT_CLASSES = [
    Components::Ui::ActionButton::BASE_CLASSES,
    Components::Ui::ActionButton::VARIANTS[:primary]
  ].join(" ").freeze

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
    a(href:, class: CANCEL_CLASSES) { title }
  end

  def submit(title, **html_options)
    button(type: "submit", **html_options, class: [SUBMIT_CLASSES, html_options[:class]].compact.join(" ")) { title }
  end
end
