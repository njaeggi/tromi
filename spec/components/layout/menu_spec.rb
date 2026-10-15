# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Layout::Menu do
  subject(:html) { described_class.new.render_in(view_context) }

  it "raises not implemented" do
    expect { html }.to raise_error(NotImplementedError, "Components::Layout::Menu must implement #view_template")
  end
end
