# frozen_string_literal: true

class Views::Collections::Show < Views::Base
  def initialize(collection:, products:)
    @collection = collection
    @products = products
  end

  def view_template
    Ui::PageHeader(
      title: @collection.to_s,
      back_path: collections_path,
      back_title: t("layout.menu.collections")
    ) do
      Ui::Button(href: edit_collection_path(@collection), title: t("global.edit"), icon: "pencil", variant: :outline)
      Ui::Button(href: new_collection_product_path(@collection), title: t(".new_product"), icon: "plus")
      Ui::Dropdown(icon: "ellipsis", variant: :outline, chevron: false) do |menu|
        menu.destroy_item(collection_path(@collection))
      end
    end

    render_table
  end

  private

  def render_table
    Ui::Table(@products, href: -> { collection_product_path(@collection, it) }) do |table|
      table.column(t(".table.product")) { Ui::NameWithSku(it) }
      table.column(t(".table.material_cost")) { number_to_currency(it.material_cost) }

      table.actions do |product|
        Ui::Button(href: edit_collection_product_path(@collection, product), icon: "pencil", variant: :plain)
        Ui::Dropdown(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
          menu.destroy_item(collection_product_path(@collection, product))
        end
      end
    end
  end
end
