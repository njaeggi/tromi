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
      Ui::Button::Edit(edit_collection_path(@collection))
      Ui::Button::Destroy(collection_path(@collection))
      Ui::Button::Navigate(new_collection_product_path(@collection), title: t(".new_product"), icon: "plus")
    end

    render_table
  end

  private

  def render_table
    Ui::Table(@products, href: -> { collection_product_path(@collection, it) }) do |table|
      table.column(t(".table.product")) { Ui::NameWithSku(it) }
      table.column(t(".table.material_cost")) { number_to_currency(it.material_cost) }

      table.actions do |product|
        Ui::Button::Edit(edit_collection_product_path(@collection, product), variant: :plain)
        Ui::Dropdown(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
          menu.destroy_item(collection_product_path(@collection, product))
        end
      end
    end
  end
end
