# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::CareLabels::OrientationSelectField do
  subject(:html) do
    Components::Ui::Form.new(path: collections_path) do |form|
      form.field_for(described_class, :orientation, label: "Orientation", selected: "normal_flipped",
                                                    select_options: Products::CareLabelsController::ORIENTATIONS,
                                                    data: { foo: "bar" })
    end.render_in(view_context)
  end

  it "renders radio buttons with explanation cards" do
    expect(page).to have_selector("fieldset > legend", text: "Orientation")

    expect(page).to have_element(:input, type: "radio", name: "orientation", data: { foo: "bar" }, count: 4,
                                         visible: false)
    expect(page).to have_field("Top / Top", type: "radio", with: "normal_normal", visible: false)
    expect(page).to have_field("Top / Bottom", type: "radio", with: "normal_flipped", visible: false)
    expect(page).to have_field("Bottom / Top", type: "radio", with: "flipped_normal", visible: false)
    expect(page).to have_field("Bottom / Bottom", type: "radio", with: "flipped_flipped", visible: false)

    # Check correct layout of phlex icons
    expect(page).to have_element(:svg, count: 8)
    expect(page).to have_element(:svg, class: "rotate-180", count: 4)
  end

  it "selects given orientation" do
    expect(page).to have_field("Top / Bottom", type: "radio", checked: true, visible: false)
    expect(page).to have_field("Top / Top", type: "radio", checked: false, visible: false)
  end
end
