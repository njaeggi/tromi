# frozen_string_literal: true

class Views::Collections::Show < Views::Base
  TABLE_HEADERS = [
    "views.collections.show.table.product",
    "views.collections.show.table.material_cost",
    nil
  ].freeze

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
      Ui::Button::Edit(edit_collection_path(@collection))
      Ui::Button::Destroy(collection_path(@collection))
      Ui::Button::Navigate(new_collection_product_path(@collection), title: t(".new_product"), icon: "plus")
    end

    render_table
  end

  private

  def render_table
    Ui::Table(@products, table_headers: TABLE_HEADERS) do |product, table|
      table.row(href: collection_product_path(@collection, product)) do |row|
        row.cell do
          div { product.name }
          div(class: "mt-0.5 text-xs text-muted") { product.sku }
        end

        row.cell { number_to_currency(product.material_cost) }

        row.group_cell do
          Ui::Button::Edit(edit_collection_product_path(@collection, product), variant: :plain)
          Ui::Button::Menu(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
            menu.destroy_item(collection_product_path(@collection, product))
          end
        end
      end
    end
  end
end
