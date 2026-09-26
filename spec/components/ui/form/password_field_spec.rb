# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Ui::Form::PasswordField do
  subject(:html) do
    Components::Ui::BasicForm.new(path: session_path) do |form|
      form.password_field(:password, label: "Custom Password")
    end.render_in(view_context)
  end

  it "renders password input" do
    expect(page).to have_selector("input[type=\"password\"][name=\"password\"]")
    expect(page).to have_field("Custom Password", type: "password")
  end
end
