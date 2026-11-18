# frozen_string_literal: true

# Chrome 158 rejects the "*" origin Capybara 3.40 uses to clear storage in reset_sessions!
# TODO: Remove once capybara releases a fix for this
ENV["SE_BROWSER_VERSION"] ||= "157"

RSpec.configure do |config|
  config.before(:each, type: :system) do
    browser = ENV["HEADLESS"]&.casecmp?("false") ? :chrome : :headless_chrome
    driven_by :selenium, using: browser, screen_size: [1400, 900]
  end
end
