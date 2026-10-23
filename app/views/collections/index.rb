# frozen_string_literal: true

class Views::Collections::Index < Views::Base
  TABLE_HEADERS = [
    "views.collections.index.table.collection",
    "views.collections.index.table.edition",
    "views.collections.index.table.products",
    nil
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
    Ui::Table(@collections, table_headers: TABLE_HEADERS) do |collection, table|
      table.row(href: collection_path(collection)) do |row|
        row.cell { collection.name }

        row.cell { collection.edition }

        row.cell { collection.products_count }

        row.cell(class: "w-px") do
          span(class: "flex justify-end text-muted transition-colors group-hover:text-secondary") do
            render PhlexIcons::Icon.new("chevron-right", class: "size-4")
          end
        end
      end
    end
  end
end
