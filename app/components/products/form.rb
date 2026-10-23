# frozen_string_literal: true

class Components::Products::Form < Components::Base
  def initialize(product:, materials:, path:)
    @product = product
    @materials = materials
    @path = path
  end

  def view_template
    Ui::Form(model: @product, path: @path) do |form|
      render_details(form)
      render_bill_of_materials(form)
      render_care(form)

      form.actions do
        form.submit t("global.save")
        form.cancel t("global.cancel"), collection_path(@product.collection)
      end
    end
  end

  private

  def render_details(form)
    form.group(t(".details.title")) do
      form.row do
        form.text_field :name

        if Setting.instance.product_sku_pattern
          form.number_field :sku_number
        else
          form.text_field :sku
        end
      end

      form.row do
        form.enum_select_field :line
        form.country_select_field :manufacturing_country
      end
    end
  end

  def render_bill_of_materials(form)
    form.group(t(".materials.title")) do
      form.nested_fields_for(:bill_of_materials, sortable: true) do |nested_form|
        Products::BillOfMaterialFields(form: nested_form, materials: @materials)
      end
    end
  end

  def render_care(form)
    form.group(t(".care.title")) do
      form.row do
        form.enum_select_field :washing
        form.enum_select_field :bleaching
        form.enum_select_field :tumble_drying
      end

      form.row do
        form.enum_select_field :ironing
        form.enum_select_field :professional_cleaning
      end

      form.text_area :care_instructions
    end
  end
end
