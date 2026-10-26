# frozen_string_literal: true

class Views::Collections::Edit < Views::Base
  def initialize(collection:)
    @collection = collection
  end

  def view_template
    Ui::PageHeader(title: t(".title"), back_path: collection_path(@collection), back_title: @collection.to_s)

    Collections::Form(
      collection: @collection,
      path: collection_path(@collection),
      cancel_path: collection_path(@collection)
    )
  end
end
