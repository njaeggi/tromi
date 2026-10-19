# frozen_string_literal: true

class Views::Settings::Edit < Views::Base
  def initialize(setting:)
    @setting = setting
  end

  def view_template
    h1(class: "mb-6 text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }

    render Components::Ui::Form.new(model: @setting, path: settings_path) do |form|
      render Components::Ui::Card.new(title: t(".groups.general")) do
        form.row do
          form.text_field :label_name
          form.text_field :label_code
        end
        form.text_field :product_sku_pattern,
                        hint: t(".hints.product_sku_pattern", placeholders: available_placeholders)
      end

      form.actions do
        form.submit t("global.save")
      end
    end
  end

  private

  def available_placeholders = ::Products::SkuGenerator::PLACEHOLDERS.keys.map { "{#{it}}" }.join(", ")
end
