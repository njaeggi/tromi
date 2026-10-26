# frozen_string_literal: true

class Views::Materials::Show < Views::Base
  def initialize(material:)
    @material = material
  end

  def view_template
    Ui::PageHeader(
      title: @material.to_s,
      subtitle: timestamps(@material),
      back_path: materials_path,
      back_title: t("layout.menu.materials")
    ) do
      Ui::Button::Edit(edit_material_path(@material), title: t("global.edit"), variant: :primary)
      Ui::Button::Menu(icon: "ellipsis", variant: :outline, chevron: false) do |menu|
        menu.destroy_item(material_path(@material))
      end
    end

    div(class: "flex flex-col gap-6") do
      render_stats
      render_specifications
      render_sourcing
    end
  end

  private

  def render_stats
    div(class: "grid grid-cols-2 gap-4 lg:grid-cols-4") do
      render_stat(:quantity) { render_quantity }
      render_stat(:unit_cost) { number_to_currency(@material.unit_cost) }
      render_stat(:stock_value) { number_to_currency(@material.stock_value) }
    end
  end

  def render_stat(key, &)
    Ui::Card(title: t(".stats.#{key}.title")) do
      div(class: "text-lg font-semibold tracking-tight text-primary", &)
    end
  end

  def render_specifications
    Ui::Card(title: t(".specifications.title")) do
      div(class: "grid grid-cols-2 gap-4 sm:grid-cols-3") do
        render_attribute(:composition, @material.composition) unless @material.is_a?(Material::Trim)

        @material.specifications.each do |attribute, unit|
          render_attribute(attribute, @material[attribute]) do |value|
            plain number_with_precision(value, strip_insignificant_zeros: true)
            whitespace
            span(class: "text-muted") { human_unit(unit) }
          end
        end

        render_attribute(:type, @material.model_name.human)
        render_attribute(:sku, @material.sku)
      end
    end
  end

  def render_sourcing
    Ui::Card(title: t(".sourcing.title")) do
      div(class: "grid grid-cols-2 gap-4 sm:grid-cols-3") do
        render_attribute(:manufacturer, @material.manufacturer)
        render_attribute(:moq, @material.moq)
        render_attribute(:supplier, @material.supplier)
        render_attribute(:supplier_sku, @material.supplier_sku)
        render_attribute(:country_of_origin, country_name(@material.country_of_origin))
      end
    end
  end

  def render_attribute(attribute, value, &)
    Ui::LabeledAttribute(label: @material.class.human_attribute_name(attribute), value:, &)
  end

  def render_quantity
    plain number_with_precision(@material.quantity, strip_insignificant_zeros: true)
    whitespace
    span(class: "text-sm font-normal text-muted") { human_unit(@material.quantity_unit) }
  end
end
