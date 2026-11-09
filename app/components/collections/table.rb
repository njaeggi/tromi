# frozen_string_literal: true

class Components::Collections::Table < Components::Base
  def initialize(collections:)
    @collections = collections
  end

  def view_template
    Ui::Table(@collections, href: -> { collection_path(it) }) do |table|
      table.column(t(".collection")) { it.name }
      table.column(t(".edition")) { it.edition }
      table.column(t(".products")) { it.products_count }

      table.column(class: "w-px") do
        render PhlexIcons::Icon.new("chevron-right", class: "size-4")
      end
    end
  end
end
