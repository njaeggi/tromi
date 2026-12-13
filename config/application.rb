# frozen_string_literal: true

require_relative "boot"

require "rails"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_view/railtie"
require "action_mailer/railtie"
require "active_job/railtie"
require "action_mailbox/engine"
require "action_text/engine"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module Tromi
  class Application < Rails::Application
    config.load_defaults 8.1

    config.time_zone = "Zurich"
    config.i18n.available_locales = [:en]

    config.autoload_lib(ignore: ["assets", "tasks"])

    config.active_record.strict_loading_by_default = true

    config.x.uploads.image_content_types = ["image/png", "image/jpeg"].freeze
    config.x.uploads.image_max_size = 5.megabytes

    config.x.version = ENV.fetch("APP_VERSION", "Development")
    config.x.changelog_url = "https://github.com/njaeggi/tromi/blob/main/CHANGELOG.md"

    config.generators do |g|
      g.test_framework :rspec, fixtures: false, view_specs: false, helper_specs: false, routing_specs: false
      g.fixture_replacement :factory_bot, dir: "spec/factories"
    end
  end
end
