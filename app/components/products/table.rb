# frozen_string_literal: true

class Components::Products::Table < Components::Base
  def initialize(collection:, products:)
    @collection = collection
    @products = products
  end

  def view_template
    Ui::Table(@products, href: -> { collection_product_path(@collection, it) }) do |table|
      table.column(t(".product")) { Ui::NameWithSku(it) }
      table.column(t(".material_cost")) { number_to_currency(it.material_cost) }

      table.actions { render_actions(it) }
    end
  end

  private

  def render_actions(product)
    Ui::Button(href: edit_collection_product_path(@collection, product), icon: "pencil", variant: :plain)
    Ui::Dropdown(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
      menu.destroy_item(collection_product_path(@collection, product))
    end
  end
end
