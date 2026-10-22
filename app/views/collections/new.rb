# frozen_string_literal: true

class Views::Collections::New < Views::Base
  def initialize(collection:)
    @collection = collection
  end

  def view_template
    div(class: "mb-6") do
      Ui::Button::Back(collections_path, title: t("layout.menu.collections"), class: "mb-2")
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }
    end

    Collections::Form(
      collection: @collection,
      path: collections_path,
      cancel_path: collections_path
    )
  end
end
