# frozen_string_literal: true

class Views::Materials::Deductions::New < Views::Base
  def initialize(material:, quantity_log:)
    @material = material
    @quantity_log = quantity_log
  end

  def view_template
    div(class: "mx-auto flex w-full max-w-sm flex-col gap-4 py-4") do
      render_material

      Ui::Keypad(
        model: @quantity_log,
        path: material_deductions_path(@material),
        attribute: :quantity,
        label: t(".amount_label"),
        unit: human_unit(@material.quantity_unit),
        submit: t(".submit")
      )
    end
  end

  private

  def layout_options = { render_navigation: false }

  def render_material
    div(class: "flex items-start justify-between gap-4") do
      div(class: "min-w-0") { Ui::NameWithSku(@material) }

      div(class: "shrink-0 text-right") do
        div(class: "text-xs text-muted") { t(".current_stock") }
        div(class: "font-semibold tabular-nums") { value_with_unit(@material.quantity, @material.quantity_unit) }
      end
    end
  end
end
