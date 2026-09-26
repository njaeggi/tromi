# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::EmailField do
  subject(:html) do
    Components::Ui::BasicForm.new(path: session_path) do |form|
      form.email_field(:email_address)
    end.render_in(view_context)
  end

  it "renders email input" do
    expect(page).to have_field("Email address", type: "email")
    expect(page).to have_selector("input[type=\"email\"][name=\"email_address\"]")
  end
end
