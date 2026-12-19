# frozen_string_literal: true

class Views::Materials::Deductions::Show < Views::Base
  CONTAINER_CLASSES = "mx-auto flex w-full max-w-sm flex-col gap-4 py-4"
  CONFIRMATION_CLASSES = "flex flex-col items-center gap-1 py-4"
  ICON_CLASSES = "mb-2 rounded-full bg-primary p-3 text-primary-foreground"
  DETAILS_CLASSES = "rounded-corner divide-y divide-border text-sm"

  def initialize(material:, quantity_log:)
    @material = material
    @quantity_log = quantity_log
  end

  def view_template
    div(class: CONTAINER_CLASSES) do
      render_confirmation
      render_details

      Ui::Button(
        title: t(".deduct_more", material: @material.name),
        href: new_material_deduction_path(@material),
        class: "h-12"
      )
    end
  end

  private

  def layout_options = { render_navigation: false }

  def render_confirmation
    div(class: CONFIRMATION_CLASSES) do
      div(class: ICON_CLASSES) do
        render PhlexIcons::Icon.new("check", class: "size-7")
      end
      h1(class: "text-2xl font-semibold") { t(".title", quantity: quantity_with_unit) }
      p(class: "text-sm text-muted") { @material.to_s }
    end
  end

  def render_details
    dl(class: DETAILS_CLASSES) do
      render_detail(t(".stock")) { render_stock_change }
      render_detail(t(".by")) { @quantity_log.user.to_s }
    end
  end

  def render_stock_change
    del(class: "text-muted") { formatted_number(@quantity_log.stock_before) }
    plain " → "
    value_with_unit(@quantity_log.stock_after, @material.quantity_unit)
  end

  def render_detail(label, &)
    div(class: "flex justify-between p-4") do
      dt(class: "text-muted") { label }
      dd(&)
    end
  end

  def quantity_with_unit = "#{formatted_number(@quantity_log.quantity)} #{human_unit(@material.quantity_unit)}"

  def formatted_number(value) = number_with_precision(value, strip_insignificant_zeros: true)
end
