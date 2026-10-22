# frozen_string_literal: true

class Views::Collections::Edit < Views::Base
  def initialize(collection:)
    @collection = collection
  end

  def view_template
    div(class: "mb-6") do
      Ui::Button::Back(collection_path(@collection), title: @collection.to_s, class: "mb-2")
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }
    end

    Collections::Form(
      collection: @collection,
      path: collection_path(@collection),
      cancel_path: collection_path(@collection)
    )
  end
end
