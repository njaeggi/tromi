# frozen_string_literal: true

class Views::Collections::Index < Views::Base
  def initialize(collections:)
    @collections = collections
  end

  def view_template
    Ui::PageHeader(title: t(".title")) do
      Ui::Button::Navigate(new_collection_path, title: t("global.new"), icon: "plus")
    end

    render_table
  end

  private

  def render_table
    Ui::Table(@collections, href: -> { collection_path(it) }) do |table|
      table.column(t(".table.collection")) { it.name }
      table.column(t(".table.edition")) { it.edition }
      table.column(t(".table.products")) { it.products_count }

      table.column(class: "w-px") do
        render PhlexIcons::Icon.new("chevron-right", class: "size-4")
      end
    end
  end
end
