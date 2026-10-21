# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Plain do
  subject(:html) { described_class.new(title: "Add", data: { action: "foo#bar" }).render_in(view_context) }

  it "renders button" do
    expect(page).to have_element(:button, type: "button", data: { action: "foo#bar" }, text: "Add")
  end
end
