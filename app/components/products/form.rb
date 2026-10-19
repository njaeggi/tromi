# frozen_string_literal: true

class Components::Products::Form < Components::Base
  def initialize(product:, materials:, path:)
    @product = product
    @materials = materials
    @path = path
  end

  def view_template
    render Components::Ui::Form.new(model: @product, path: @path) do |form|
      form.text_field :name
      if Setting.instance.product_sku_pattern
        form.number_field :sku_number
      else
        form.text_field :sku
      end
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
        render Components::Products::BillOfMaterialFields.new(form: nested_form, materials: @materials)
      end
    end
  end
end
