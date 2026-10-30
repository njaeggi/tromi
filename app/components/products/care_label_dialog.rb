# frozen_string_literal: true

class Components::Products::CareLabelDialog < Components::Base
  ID = "care-label-dialog"
  FORM_ID = "care-label-form"

  def initialize(product:)
    @product = product
  end

  def view_template
    Ui::Dialog(id: ID, title: t(".title"), subtitle: @product.to_s) do |dialog|
      dialog.body do
        Ui::Form(
          path: collection_product_care_label_path(@product.collection, @product),
          method: :get,
          id: FORM_ID,
          data: { turbo: "false" }
        ) do |form|
          form.toggle_group_field :size, Product::SIZES, label: t(".size")
          form.field_for Products::CareLabels::OrientationSelectField, :orientation, label: t(".orientation"),
                                                                                     select_options: ::Products::CareLabelsController::ORIENTATIONS,
                                                                                     selected: "normal_flipped"
        end
      end

      dialog.footer do
        Ui::Button(title: t("global.cancel"), variant: :outline, data: { action: "dialog#close" })
        Ui::Button(title: t(".download"), icon: "download", type: "submit", form: FORM_ID)
      end
    end
  end
end
