# frozen_string_literal: true

require "capybara/rspec"

module HtmlHelper
  def page
    Capybara.string(html)
  end
end

RSpec.configure do |config|
  config.include Capybara::RSpecMatchers, file_path: %r{spec/(components|views)/}
  config.include HtmlHelper, file_path: %r{spec/(components|views)/}
end
