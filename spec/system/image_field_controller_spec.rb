# frozen_string_literal: true

require "rails_helper"

RSpec.describe "image field controller", type: :system do
  before do
    setting = build(:setting, brand_logo: nil)

    render_component do
      Components::Ui::Form(model: setting, path: settings_path) do |form|
        form.image_field :brand_logo
      end
    end
  end

  it "previews selected image" do
    attach_file "Brand logo", Rails.root.join("spec/fixtures/files/logo.png"), make_visible: true

    expect(page).to have_selector("img[alt=\"Brand logo\"][src^=\"blob:\"]")
    expect(page).to have_no_content("Select image")
  end
end
