require "rails_helper"

RSpec.describe Components::Ui::Button do
  subject(:html) { described_class.new("Some Button Text", "/foo").render_in(view_context) }

  it "renders a button_to form with the title" do
    expect(page).to have_selector("form[action=\"/foo\"]")
    expect(page).to have_button("Some Button Text")
  end
end
