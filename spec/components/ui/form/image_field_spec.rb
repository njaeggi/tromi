# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::ImageField do
  let(:setting) { create(:setting) }
  subject(:html) do
    Components::Ui::Form.new(model: setting, path: settings_path) do |form|
      form.image_field(:brand_logo)
    end.render_in(view_context)
  end

  it "renders file input" do
    expect(page).to have_field("Brand logo", type: "file")
    expect(page).to have_element(:form, enctype: "multipart/form-data")
    expect(page).to have_element(:input, accept: "image/png,image/jpeg,image/webp")
    expect(page).to have_element(:label, data: { image_field_target: "dropZone", action: /image-field#drop/ })
    expect(page).to have_content("PNG, JPEG or WebP, max. 5 MB.")
  end

  it "renders preview" do
    expect(page).to have_element(:img, alt: "Brand logo", src: /logo\.png/)
    expect(page).to have_content("Change")
    expect(page).to have_no_selector("span", text: "Select image")
  end

  context "without attachment" do
    let(:setting) { create(:setting, brand_logo: nil) }

    it "renders placeholder" do
      expect(page).to have_content("Select image")
      expect(page).to have_no_selector("img")
    end
  end
end
