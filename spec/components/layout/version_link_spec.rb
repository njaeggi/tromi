# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::VersionLink do
  subject(:html) { described_class.new(class: "block").render_in(view_context) }

  it "renders link to changelog" do
    expect(page).to have_link(
      "Version Development",
      href: "https://github.com/njaeggi/tromi/blob/main/CHANGELOG.md",
      class: "block",
      target: "_blank"
    )
  end
end
