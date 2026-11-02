# frozen_string_literal: true

class Components::Ui::Form < Components::Base
  FORM_CLASSES = "flex flex-col gap-4 sm:gap-5"
  ROW_CLASSES = "grid gap-4 sm:auto-cols-fr sm:grid-flow-col sm:gap-5"
  ACTIONS_CLASSES = "mt-2 flex items-center gap-2"
  GROUP_CLASSES = "grid gap-3 border-b border-border pb-5 sm:pb-6 md:grid-cols-[12rem_1fr] md:gap-8"
  GROUP_TITLE_CLASSES = "text-sm font-semibold text-primary"
  GROUP_HINT_CLASSES = "mt-1 text-xs text-muted"
  GROUP_FIELDS_CLASSES = "flex flex-col gap-4 sm:gap-5"
  BASE_ERRORS_CLASSES = "flex flex-col gap-1 rounded-xl border border-red-300 bg-red-100 px-4 py-3 " \
                        "text-sm font-medium text-red-800"

  delegate :object, to: :@form

  def initialize(path:, model: false, **html_options)
    @model = model
    @path = path
    @html_options = html_options
  end

  def view_template
    form_with model: @model, url: @path, **mix({ class: FORM_CLASSES }, @html_options) do |form|
      @form = form
      render_base_errors
      yield self
    end
  end

  def row(&)
    div(class: ROW_CLASSES, &)
  end

  def group(title, hint: nil, &)
    section(class: GROUP_CLASSES) do
      div do
        h2(class: GROUP_TITLE_CLASSES) { title }
        p(class: GROUP_HINT_CLASSES) { hint } if hint
      end

      div(class: GROUP_FIELDS_CLASSES, &)
    end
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

  def text_area(attribute, **)
    field_for(Components::Ui::Form::TextArea, attribute, **)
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

  def image_field(attribute, **)
    field_for(Components::Ui::Form::ImageField, attribute, **)
  end

  def checkbox_field(attribute, **)
    field_for(Components::Ui::Form::CheckboxField, attribute, **)
  end

  def select_field(attribute, choices, **)
    field_for(Components::Ui::Form::SelectField, attribute, choices:, **)
  end

  def toggle_group_field(attribute, options, **)
    field_for(Components::Ui::Form::ToggleGroupField, attribute, options:, **)
  end

  def country_select_field(attribute, **)
    select_field(attribute, country_select_options, **)
  end

  def enum_select_field(attribute, **)
    choices = model_class.defined_enums.fetch(attribute.to_s).keys.map do |value|
      [model_class.human_enum_name(attribute, value), value]
    end

    select_field(attribute, choices, **)
  end

  def fields_for(association, record = nil, **)
    parent_form = @form

    parent_form.fields_for(association, record, **) do |nested_form|
      @form = nested_form
      yield self
    ensure
      @form = parent_form
    end
  end

  def nested_fields_for(association, sortable: false, &)
    render Components::Ui::Form::NestedFields.new(
      form: self,
      association:,
      add_title: I18n.t("components.ui.form.nested_fields.add"),
      sortable:
    ), &
  end

  def field_for(field_class, attribute, **)
    render field_class.new(form: @form, attribute:, **)
  end

  def cancel(title, href)
    Ui::Button(href:, title:, variant: :outline)
  end

  def submit(title, **)
    Ui::Button(title:, type: "submit", **)
  end

  private

  def render_base_errors
    messages = object ? object.errors.full_messages_for(:base) : []
    return if messages.empty?

    div(class: BASE_ERRORS_CLASSES, role: "alert") do
      messages.each { |message| p { message } }
    end
  end

  def model_class = @model_class ||= object.class
end
