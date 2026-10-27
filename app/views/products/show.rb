# frozen_string_literal: true

class Views::Products::Show < Views::Base
  def initialize(product:)
    @product = product
  end

  def view_template
    Ui::PageHeader(
      title: @product.to_s,
      subtitle: timestamps(@product),
      back_path: collection_path(@product.collection),
      back_title: @product.collection.to_s
    ) do
      Ui::Button::Edit(
        edit_collection_product_path(@product.collection, @product), title: t("global.edit"), variant: :primary
      )
      Ui::Button::Menu(icon: "ellipsis", variant: :outline, chevron: false) do |menu|
        menu.destroy_item(collection_product_path(@product.collection, @product))
      end
    end

    render_stats
  end

  private

  def render_stats
    div(class: "grid grid-cols-2 gap-4 lg:grid-cols-4") do
      render_stat(:material_cost) { number_to_currency(@product.material_cost) }
      render_stat(:line) { Product.human_enum_name(:line, @product.line) }
      render_stat(:country_of_origin) { country_name(@product.manufacturing_country) }
    end
  end

  def render_stat(key, &)
    Ui::Card(title: t(".stats.#{key}.title")) do
      div(class: "text-lg font-semibold tracking-tight text-primary", &)
    end
  end
end
