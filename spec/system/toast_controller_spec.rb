# frozen_string_literal: true

require "rails_helper"

RSpec.describe "toast controller", type: :system do
  before do
    stub_const("Components::Ui::Flash::TOAST_DELAY", 1_000)

    render_component do
      render Components::Ui::Flash.new(alert: "Something went wrong")
    end
  end

  it "shows message" do
    expect(page).to have_selector("[role=\"alert\"]", text: "Something went wrong")
  end

  it "dismisses on click" do
    find("[role=\"alert\"] button").click

    expect(page).to have_no_selector("[role=\"alert\"]")
  end

  it "dismisses after delay" do
    expect(page).to have_selector("[role=\"alert\"]")

    using_wait_time(2) do
      expect(page).to have_no_selector("[role=\"alert\"]")
    end
  end
end
