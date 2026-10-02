# frozen_string_literal: true

class Components::Products::Form < Components::Base
  def initialize(product:, materials:, path:)
    @product = product
    @materials = materials
    @path = path
  end

  def view_template
    render Components::Ui::Form.new(model: @product, path: @path) do |form|
      form.fields do
        form.text_field :name
        form.text_field :sku
        render_bill_of_materials(form)
      end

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

      form.nested_fields_for(:bill_of_materials, add_title: t(".add_material")) do |nested_form|
        render Components::Products::BillOfMaterialFields.new(form: nested_form, materials: @materials)
      end
    end
  end
end
