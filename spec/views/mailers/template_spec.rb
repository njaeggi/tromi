# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Mailers::Template do
  let(:template) do
    described_class.new(
      title: "Reset your password",
      body: [
        "Hi Tony",
        "Use the link below."
      ],
      action: {
        label: "Do something",
        url: "https://tromi.local/fixmyproblems"
      }
    )
  end
  let(:html) { template.call }
  let(:page) { Capybara.string(html) }

  it "renders content" do
    expect(page).to have_selector("h1", text: "Reset your password")
    expect(page).to have_text("Hi Tony")
    expect(page).to have_text("Use the link below.")
    expect(page).to have_link("Do something", href: "https://tromi.local/fixmyproblems")
  end
end
