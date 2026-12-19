# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Materials::Deductions::Show do
  let(:material) { create(:button, quantity: 6000) }
  let(:user) { create(:user, email_address: "cutter@tromi.local") }
  let(:quantity_log) { material.deduct(50, user:) }
  subject(:html) { described_class.new(material:, quantity_log:).render_in(view_context) }

  it "renders deduction" do
    expect(page).to have_text("Deducted 50 pcs")
    expect(page).to have_text("6000 → 5950 pcs")
    expect(page).to have_text("cutter@tromi.local")
    expect(page).to have_link("Deduct more Corozo Button", href: new_material_deduction_path(material))
  end

  it "renders layout without navigation" do
    allow(view_context).to receive(:authenticated?).and_return(true)

    expect(page).to have_no_selector("nav")
  end
end
