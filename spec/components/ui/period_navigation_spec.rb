# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::PeriodNavigation do
  subject(:html) do
    described_class.new(
      title: "October 2026",
      subtitle: "1 – 31 Oct 2026",
      previous_path: "/previous",
      next_path: "/next"
    ).render_in(view_context)
  end

  it "renders navigation" do
    expect(page).to have_text("October 2026")
    expect(page).to have_text("1 – 31 Oct 2026")
    expect(page).to have_link(href: "/previous")
    expect(page).to have_link(href: "/next")
  end
end
