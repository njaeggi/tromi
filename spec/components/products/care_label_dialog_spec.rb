# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Products::CareLabelDialog do
  subject(:html) { described_class.new.render_in(view_context) }

  it "renders dialog with title title" do
    expect(page).to have_element(:dialog, id: "care-label-dialog", data: { controller: "dialog" }, visible: false)
  end
end
