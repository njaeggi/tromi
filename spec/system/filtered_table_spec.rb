# frozen_string_literal: true

require "rails_helper"

RSpec.describe "filtered table", type: :system do
  let(:path) { materials_path }

  before do
    create(:fabric, name: "Cotton")
    create(:fabric, name: "Wool")
    create(:trim, name: "Zipper")

    sign_in_as(create(:user))
    visit path
  end

  it "filters records and advances url" do
    expect(page).to have_content("Zipper")
    expect(page).to have_content("Cotton")

    within("turbo-frame#table_frame") { click_on "Fabric" }

    expect(page).to have_no_content("Zipper")
    expect(page).to have_content("Cotton")
    expect(page).to have_current_path(materials_path(type: "Material::Fabric"))

    within("turbo-frame#table_frame") { click_on "All" }

    expect(page).to have_content("Zipper")
    expect(page).to have_current_path(materials_path)
  end

  context "with other query param" do
    let(:path) { materials_path(order: "name", order_direction: "desc") }

    it "keeps other query params on filter change" do
      within("turbo-frame#table_frame") { click_on "Fabric" }

      expect(page).to have_current_path(materials_path(order: "name", order_direction: "desc", type: "Material::Fabric"))
    end
  end

  context "with page query param" do
    let(:path) { materials_path(page: 2) }

    it "removes page param on filter change" do
      within("turbo-frame#table_frame") { click_on "Fabric" }

      expect(page).to have_current_path(materials_path(type: "Material::Fabric"))
    end
  end
end
