# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Submit do
  subject(:html) { described_class.new(title: "Save", class: "w-full").render_in(view_context) }

  it "renders submit button" do
    expect(page).to have_button("Save", type: "submit")
    expect(page).to have_selector("button.w-full.inline-flex")
  end
end
