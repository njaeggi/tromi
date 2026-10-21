# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Edit do
  subject(:html) { described_class.new("/foo/edit").render_in(view_context) }

  it "renders icon link" do
    expect(page.find_link(href: "/foo/edit")).to have_selector("svg")
  end
end
