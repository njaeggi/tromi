# frozen_string_literal: true

class Components::Ui::Form::NestedFields < Components::Base
  NEW_RECORD_INDEX = "NEW_RECORD"

  def initialize(form:, association:, add_title:)
    @form = form
    @association = association
    @add_title = add_title
  end

  def view_template(&)
    div(class: "flex flex-col gap-3", data: {
          controller: "nested-form",
          nested_form_placeholder_value: NEW_RECORD_INDEX
        }) do
      div(class: "flex flex-col gap-3", data: { nested_form_target: "rows" }) do
        @form.fields_for(@association) { |nested_form| render_row(nested_form, &) }
      end

      template(data: { nested_form_target: "template" }) do
        @form.fields_for(@association, new_record, child_index: NEW_RECORD_INDEX) do |nested_form|
          render_row(nested_form, &)
        end
      end

      render Components::Ui::Button::Plain.new(
        title: @add_title, icon: "plus", variant: :outline, class: "self-start",
        data: { action: "nested-form#add" }
      )
    end
  end

  private

  def render_row(nested_form)
    record = nested_form.object

    div(class: "flex items-start gap-2", hidden: record.marked_for_destruction?, data: { nested_form_row: true }) do
      div(class: "flex-1") { yield nested_form }
      nested_form.hidden_field :_destroy, data: { nested_form_destroy: true } if record.persisted?

      render Components::Ui::Button::Plain.new(
        icon: "trash-2", variant: :outline, class: "mt-5.5 h-9 sm:mt-6.5 sm:h-10",
        data: { action: "nested-form#remove" }
      )
    end
  end

  def new_record = @form.object.class.reflect_on_association(@association).klass.new
end
