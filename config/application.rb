# frozen_string_literal: true

require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module Tromi
  class Application < Rails::Application
    config.load_defaults 8.1

    config.autoload_lib(ignore: ["assets", "tasks"])

    config.generators do |g|
      g.test_framework :rspec, fixtures: false, view_specs: false, helper_specs: false, routing_specs: false
      g.fixture_replacement :factory_bot, dir: "spec/factories"
    end
  end
end
