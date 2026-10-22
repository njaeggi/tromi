# frozen_string_literal: true

class Views::Collections::Index < Views::Base
  TABLE_HEADERS = [
    "views.collections.index.table.collection",
    "views.collections.index.table.edition",
    "views.collections.index.table.products"
  ].freeze

  def initialize(collections:)
    @collections = collections
  end

  def view_template
    div(class: "mb-6 flex items-end justify-between gap-4") do
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }

      Ui::Button::Navigate(new_collection_path, title: t("global.new"), icon: "plus")
    end

    render_table
  end

  private

  def render_table
    Ui::CrudTable(@collections, table_headers: TABLE_HEADERS, action_header: true) do |collection, table|
      table.cell { collection.name }

      table.cell { collection.edition }

      table.cell { collection.products_count }

      table.actions_cell do
        Ui::Button::Navigate(collection_path(collection), icon: "eye", variant: :outline)
      end
    end
  end
end
