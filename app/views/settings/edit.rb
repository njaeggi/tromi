# frozen_string_literal: true

class Views::Settings::Edit < Views::Base
  def initialize(setting:)
    @setting = setting
  end

  def view_template
    h1(class: "mb-6 text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }

    Ui::Form(model: @setting, path: settings_path) do |form|
      form.group(t(".brand.title")) do
        form.row do
          form.text_field :brand_name
          form.text_field :brand_code
        end

        form.image_field :brand_logo
      end

      form.group(t(".product_skus.title"), hint: t(".product_skus.hint")) do
        form.text_field :product_sku_pattern,
                        hint: t(".product_skus.pattern_hint", placeholders: available_placeholders)
      end

      form.actions do
        form.submit t("global.save")
      end
    end
  end

  private

  def available_placeholders = ::Products::SkuGenerator::PLACEHOLDERS.keys.map { "{#{it}}" }.join(", ")
end
