# frozen_string_literal: true

class Components::Products::BillOfMaterialFields < Components::Base
  def initialize(form:, materials:)
    @form = form
    @materials = materials
  end

  def view_template
    div(class: "flex items-start gap-2") do
      div(class: "flex-1") { @form.select_field :material_id, material_choices }
      div(class: "w-32") { @form.number_field :quantity, step: "0.01" }
    end
  end

  private

  def material_choices = @materials.map { [it.to_s, it.id] }
end
