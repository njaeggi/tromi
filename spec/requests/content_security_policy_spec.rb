# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Content security policy", type: :request do
  it "sets policy" do
    get new_session_path

    expect(response.headers["Content-Security-Policy"]).to include(
      "default-src 'self'",
      "style-src 'self' 'unsafe-inline'",
      "object-src 'none'",
      "frame-ancestors 'none'"
    )
  end

  it "allows app scripts from first visit on" do
    get new_session_path
    nonce = request.content_security_policy_nonce

    expect(nonce).to be_present
    expect(response.headers["Content-Security-Policy"]).to include(
      "script-src 'self' 'nonce-#{nonce}'"
    )
    expect(response.body).to include(
      "<script type=\"importmap\" data-turbo-track=\"reload\" nonce=\"#{nonce}\">"
    )

    get new_session_path

    expect(request.content_security_policy_nonce).to eq(nonce)
  end
end
