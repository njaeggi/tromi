# frozen_string_literal: true

class Views::Collections::Index < Views::Base
  def initialize(collections:)
    @collections = collections
  end

  def view_template
    Ui::PageHeader(title: t(".title")) do
      Ui::Button(href: new_collection_path, title: t("global.new"), icon: "plus")
    end

    Collections::Table(collections: @collections)
  end
end
