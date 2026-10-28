# frozen_string_literal: true

class Components::Products::CareLabelDialog < Components::Base
  ID = "care-label-dialog"

  def initialize(product:)
    @product = product
  end

  def view_template
    Ui::Dialog(id: ID, title: t(".title"), subtitle: @product.to_s) do |dialog|
      dialog.footer do
        Ui::Button(title: t("global.cancel"), variant: :outline, data: { action: "dialog#close" })
        Ui::Button(
          title: t(".download"),
          icon: "download",
          href: collection_product_care_label_path(@product.collection, @product),
          data: { turbo: "false" }
        )
      end
    end
  end
end
