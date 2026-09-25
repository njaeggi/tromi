# frozen_string_literal: true

RSpec.configure do |config|
  config.include Rails.application.routes.url_helpers, file_path: %r{spec/(components|views)/}
end
