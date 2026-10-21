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

    expect(page).to have_element(:img, alt: "Brand logo", src: /\Ablob:/)
    expect(page).to have_no_content("Select image")
  end

  describe "drag and drop" do
    let(:drop_zone) { find("label", text: "Select image") }

    it "shows drop hint while dragging" do
      expect(page).to have_no_content("Drop image to upload")

      dispatch_file_drag_event(drop_zone, "dragover")

      expect(page).to have_content("Drop image to upload")

      dispatch_file_drag_event(drop_zone, "dragleave")

      expect(page).to have_no_content("Drop image to upload")
    end

    it "previews dropped image" do
      dispatch_file_drag_event(drop_zone, "drop")

      expect(page).to have_element(:img, alt: "Brand logo", src: /\Ablob:/)
      expect(page).to have_no_content("Select image")
      expect(page).to have_field("Brand logo", type: "file", with: /logo\.png\z/, visible: :all)
    end

    it "ignores unsupported file type" do
      dispatch_file_drag_event(drop_zone, "drop", filename: "logo.pdf", content_type: "application/pdf")

      expect(page).to have_content("Select image")
      expect(page).to have_field("Brand logo", type: "file", with: "", visible: :all)
    end
  end
end
