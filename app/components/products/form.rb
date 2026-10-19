# frozen_string_literal: true

class Components::Products::Form < Components::Base
  def initialize(product:, materials:, path:)
    @product = product
    @materials = materials
    @path = path
  end

  def view_template
    Ui::Form(model: @product, path: @path) do |form|
      form.text_field :name
      if Setting.instance.product_sku_pattern
        form.number_field :sku_number
      else
        form.text_field :sku
      end
      form.row do
        form.text_field :collection
        form.select_field :country_of_origin, country_choices
      end

      form.row do
        form.select_field :washing, care_choices(:washing)
        form.select_field :bleaching, care_choices(:bleaching)
        form.select_field :tumble_drying, care_choices(:tumble_drying)
        form.select_field :ironing, care_choices(:ironing)
        form.select_field :professional_cleaning, care_choices(:professional_cleaning)
      end
      form.text_area :care_instructions

      render_bill_of_materials(form)

      form.actions do
        form.submit t("global.save")
        form.cancel t("global.cancel"), products_path
      end
    end
  end

  private

  def render_bill_of_materials(form)
    section(class: "flex flex-col gap-3") do
      h2(class: "text-sm font-semibold text-primary") { Product.human_attribute_name(:bill_of_materials) }

      form.nested_fields_for(:bill_of_materials, sortable: true) do |nested_form|
        Products::BillOfMaterialFields(form: nested_form, materials: @materials)
      end
    end
  end

  def country_choices
    ISO3166::Country.translations(I18n.locale)
                    .map { |code, name| [name, code] }
                    .sort_by { |name, _code| I18n.transliterate(name) }
  end

  def care_choices(attribute)
    Product.public_send(attribute.to_s.pluralize)
           .keys
           .map { [I18n.t("activerecord.enums.product.#{attribute}.#{it}"), it] }
  end
end
