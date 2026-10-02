# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Button::Navigate do
  context "with text only" do
    subject(:html) { described_class.new("/foo", title: "Some Button Text").render_in(view_context) }

    it "renders link with text" do
      expect(page).to have_link("Some Button Text", href: "/foo")
      expect(page).to have_no_selector("svg")
    end
  end

  context "with icon only" do
    subject(:html) { described_class.new("/foo", icon: "pencil").render_in(view_context) }

    it "renders link with icon" do
      expect(page).to have_selector("a[href=\"/foo\"] svg")
    end
  end

  context "with icon and text" do
    subject(:html) { described_class.new("/foo", icon: "pencil", title: "Edit").render_in(view_context) }

    it "renders link with icon and text" do
      expect(page).to have_selector("a[href=\"/foo\"] svg")
      expect(page).to have_link("Edit", href: "/foo")
    end
  end

  context "with unknown variant" do
    subject(:html) { described_class.new("/foo", title: "Foo", variant: :unknown).render_in(view_context) }

    it "raises error" do
      expect { html }.to raise_error(KeyError)
    end
  end
end
