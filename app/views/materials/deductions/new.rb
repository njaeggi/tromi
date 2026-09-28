# frozen_string_literal: true

class Views::Materials::Deductions::New < Views::Base
  def initialize(material:, quantity_log:, notice: nil)
    @material = material
    @quantity_log = quantity_log
    @notice = notice
  end

  def view_template
    div(class: "mx-auto w-full max-w-sm pt-12") do
      render_material
      render_notice
      render_form
    end
  end

  private

  def render_material
    div(class: "rounded-2xl border border-border bg-surface p-5 shadow-sm") do
      h1(class: "mt-1 text-xl font-semibold tracking-tight") { @material.name }
      div(class: "mt-0.5 font-mono text-xs text-muted") { @material.sku }

      div(class: "mt-5 text-sm text-muted") { @material.class.human_attribute_name(:quantity) }
      div(class: "text-3xl font-semibold tabular-nums") do
        number_with_precision(@material.quantity, strip_insignificant_zeros: true)
      end
    end
  end

  def render_notice
    div(class: "mt-6 rounded-lg bg-green-50 px-3 py-2 text-sm text-green-700") { @notice } if @notice
  end

  def render_form
    render Components::Ui::BasicForm.new(model: @quantity_log, path: deduct_path(@material),
                                         scope: "material_quantity_log", class: "mt-6") do |form|
      form.fields do
        form.number_field :quantity, label: t(".quantity_label"),
                                     step: "0.05",
                                     min: "0.05",
                                     required: true,
                                     autofocus: true
      end

      form.actions do
        form.submit t(".submit"), class: "w-full"
      end
    end
  end
end
