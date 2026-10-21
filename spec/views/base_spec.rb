# frozen_string_literal: true

require "rails_helper"

RSpec.describe Views::Base do
  let(:view_class) do
    Class.new(Views::Base) do
      def view_template
        h1 { "foo" }
      end
    end
  end

  subject(:html) { view_class.new.render_in(view_context) }

  it "wraps the view template in the main_content turbo frame" do
    expect(page).to have_element(:html, lang: "en")
    expect(page).to have_selector("main turbo-frame#main_content h1", text: "foo")
  end

  it "renders without layout for turbo frame request" do
    allow(view_context).to receive(:turbo_frame_request?).and_return(true)

    expect(html).to start_with("<turbo-frame")
    expect(page).to have_selector("turbo-frame#main_content h1", text: "foo")
  end

  it "renders flash inside turbo frame" do
    view_context.flash[:alert] = "Some alert"
    view_context.flash[:notice] = "Some notice"

    expect(page.find("turbo-frame#main_content")).to have_element(role: "alert", text: "Some alert")
    expect(page.find("turbo-frame#main_content")).to have_element(role: "status", text: "Some notice")
  end
end
