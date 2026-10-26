# frozen_string_literal: true

class Views::Collections::New < Views::Base
  def initialize(collection:)
    @collection = collection
  end

  def view_template
    Ui::PageHeader(title: t(".title"), back_path: collections_path, back_title: t("layout.menu.collections"))

    Collections::Form(
      collection: @collection,
      path: collections_path,
      cancel_path: collections_path
    )
  end
end
