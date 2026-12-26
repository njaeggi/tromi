# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Logo do
  subject(:html) { described_class.new(class: "size-8").render_in(view_context) }

  it "renders logo" do
    expect(page).to have_element(:img, src: "/icon.svg", alt: "", class: "size-8")
  end
end
