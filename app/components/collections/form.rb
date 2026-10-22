# frozen_string_literal: true

class Components::Collections::Form < Components::Base
  def initialize(collection:, path:, cancel_path:)
    @collection = collection
    @path = path
    @cancel_path = cancel_path
  end

  def view_template
    Ui::Form(model: @collection, path: @path) do |form|
      form.row do
        form.text_field :name
        form.text_field :code
        form.text_field :edition
      end

      form.actions do
        form.submit t("global.save")
        form.cancel t("global.cancel"), @cancel_path
      end
    end
  end
end
