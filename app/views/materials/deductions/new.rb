# frozen_string_literal: true

class Views::Materials::Deductions::New < Views::Base
  def initialize(material:, quantity_log:)
    @material = material
    @quantity_log = quantity_log
  end

  def view_template
    div(class: "mx-auto w-full max-w-sm pt-12") do
      render_material
      render_form
    end
  end

  private

  def layout_options = { minimal: true }

  def render_material
    div(class: "rounded-corner p-4 sm:p-5") do
      h1(class: "mt-1 text-xl font-semibold tracking-tight") { @material.name }
      div(class: "mt-0.5 font-mono text-xs text-muted") { @material.sku }

      div(class: "mt-5 text-sm text-muted") { @material.class.human_attribute_name(:quantity) }
      div(class: "text-2xl font-semibold tabular-nums sm:text-3xl") do
        plain number_with_precision(@material.quantity, strip_insignificant_zeros: true)
        whitespace
        span(class: "text-base font-normal text-muted") { human_unit(@material.class.unit(:quantity)) }
      end
    end
  end

  def render_form
    Ui::Form(model: @quantity_log, path: deduct_path(@material),
             scope: "material_quantity_log", class: "mt-6") do |form|
      form.number_field :quantity, label: t(".quantity_label"),
                                   step: "0.05",
                                   min: "0.05",
                                   required: true,
                                   autofocus: true,
                                   suffix: human_unit(@material.class.unit(:quantity))

      form.actions do
        form.submit t(".submit"), class: "w-full"
      end
    end
  end
end
