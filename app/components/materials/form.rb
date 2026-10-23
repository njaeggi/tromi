# frozen_string_literal: true

class Components::Materials::Form < Components::Base
  def initialize(material:, path:)
    @material = material
    @path = path
  end

  def view_template
    Ui::Form(model: @material, path: @path, scope: "material") do |form|
      form.hidden_field :type

      render_details(form)
      render_stock(form)
      render_specifications(form) unless @material.is_a?(Material::Trim)
      render_sourcing(form)

      form.actions do
        form.submit t("global.save")
        form.cancel t("global.cancel"), materials_path
      end
    end
  end

  private

  def render_details(form)
    form.group(t(".details.title")) do
      form.row do
        form.text_field :name
        form.text_field :sku
      end

      form.text_field :composition unless @material.is_a?(Material::Trim)
    end
  end

  def render_stock(form)
    form.group(t(".stock.title")) do
      form.row do
        form.number_field :quantity, step: "0.05", suffix: type_unit(:quantity)
        form.number_field :unit_cost, step: "0.05", prefix: t("number.currency.format.unit")
      end
    end
  end

  def render_specifications(form)
    form.group(t(".specifications.title")) do
      form.row do
        form.number_field :width, step: "1", suffix: type_unit(:width) unless @material.is_a?(Material::Thread)
        form.number_field :weight, suffix: type_unit(:weight) unless @material.is_a?(Material::Ribbon)
      end
    end
  end

  def render_sourcing(form)
    form.group(t(".sourcing.title")) do
      form.row do
        form.text_field :manufacturer
        form.number_field :moq, step: "1"
      end

      form.row do
        form.text_field :supplier
        form.text_field :supplier_sku, hint: t(".sourcing.supplier_sku_hint")
      end

      form.country_select_field :country_of_origin
    end
  end

  def type_unit(attribute) = human_unit(@material.class.unit(attribute))
end
