# frozen_string_literal: true

class Components::Products::BillOfMaterialFields < Components::Base
  def initialize(form:, materials:)
    @form = form
    @materials = materials
  end

  def view_template
    div(class: "flex flex-col gap-3") do
      @form.row do
        @form.select_field :material_id, material_choices
        @form.text_field :care_label_name, maxlength: BillOfMaterial::CARE_LABEL_NAME_MAX_LENGTH,
                                           hint: t(".care_label_name_hint")
        @form.number_field :quantity, step: "0.01"
      end
      @form.checkbox_field :exclude_from_care_label
    end
  end

  private

  def material_choices = @materials.map { [it.to_s, it.id] }
end
