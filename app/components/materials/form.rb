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
      render_specifications(form) if @material.specifications.any?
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

      unless @material.is_a?(Material::Trim)
        form.text_field :composition
        form.checkbox_field :animal_origin, hint: t(".details.animal_origin_hint")
      end
    end
  end

  def render_stock(form)
    form.group(t(".stock.title")) do
      form.row do
        form.number_field :quantity, step: "0.05",
                                     suffix: human_unit(@material.quantity_unit)

        form.number_field :unit_cost, step: "0.05",
                                      prefix: t("number.currency.format.unit"),
                                      suffix: "/#{human_unit(@material.quantity_unit)}"
      end
    end
  end

  def render_specifications(form)
    form.group(t(".specifications.title")) do
      form.row do
        @material.specifications.each do |attribute, unit|
          form.number_field attribute, step: "1", suffix: human_unit(unit)
        end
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
end
