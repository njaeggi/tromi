# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Back do
  subject(:html) { described_class.new("/foo", title: "Materials").render_in(view_context) }

  it "renders link with arrow icon" do
    expect(page).to have_link("Materials", href: "/foo")
  end
end
