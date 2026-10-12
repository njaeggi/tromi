# frozen_string_literal: true

RSpec.configure do |config|
  config.before(:each, type: :system) do
    browser = ENV["HEADLESS"]&.casecmp?("false") ? :chrome : :headless_chrome
    driven_by :selenium, using: browser, screen_size: [1400, 900]
  end
end
