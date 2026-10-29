# frozen_string_literal: true

class Views::Settings::Edit < Views::Base
  def initialize(setting:)
    @setting = setting
  end

  def view_template
    Ui::PageHeader(title: t(".title"))

    Ui::Form(model: @setting, path: settings_path) do |form|
      brand_group(form)
      product_skus_group(form)

      form.actions do
        form.submit t("global.save")
      end
    end
  end

  private

  def brand_group(form)
    form.group(t(".brand.title")) do
      form.row do
        form.text_field :brand_name
        form.text_field :brand_code, hint: t(".brand.code_hint")
      end

      form.row do
        form.text_field :brand_legal_name, hint: t(".brand.legal_name_hint")
        form.email_field :brand_email, hint: t(".brand.email_hint")
      end

      form.image_field :brand_logo
    end
  end

  def product_skus_group(form)
    form.group(t(".product_skus.title"), hint: t(".product_skus.hint")) do
      form.text_field :product_sku_pattern,
                      hint: t(".product_skus.pattern_hint", placeholders: available_placeholders)
    end
  end

  def available_placeholders = ::Products::SkuGenerator::PLACEHOLDERS.keys.map { "{#{it}}" }.join(", ")
end
