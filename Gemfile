# frozen_string_literal: true

source "https://rubygems.org"

gem "importmap-rails"
gem "pg", "~> 1.7"
gem "propshaft"
gem "puma", ">= 5.0"
gem "rails", "~> 8.1.4"
gem "stimulus-rails"
gem "turbo-rails"

gem "bcrypt", "~> 3.1.7"

gem "tzinfo-data", platforms: [:windows, :jruby]

gem "solid_cache"
gem "solid_queue"

gem "bootsnap", require: false

gem "thruster", require: false

gem "active_storage_validations", "~> 4.1"
gem "image_processing", "~> 2.1"
gem "ruby-vips", "~> 2.2", require: false

gem "phlex-icons-lucide", "~> 2.56"
gem "phlex-rails", "~> 2.4"
# refract 1.1.0 still references Prism::MissingNode, which was removed in prism 2.0
gem "prism", "< 3"
gem "tailwindcss-rails", "~> 4.6"

gem "pdf-inspector", "~> 1.3", group: :test, require: "pdf/inspector"
gem "prawn", "~> 2.5"
gem "prawn-qrcode", "~> 0.6"

gem "rqrcode", "~> 3.2"

gem "countries", "~> 8.1"

gem "pagy", "~> 43.8"

group :development, :test do
  gem "debug", platforms: [:mri, :windows], require: "debug/prelude"

  gem "pry"

  gem "bundler-audit", require: false

  gem "brakeman", require: false

  gem "rubocop", require: false
  gem "rubocop-performance", require: false
  gem "rubocop-rails", require: false

  gem "factory_bot_rails", "~> 6.5"
  gem "rspec-rails", "~> 8.0"
end

group :development do
  gem "letter_opener", "~> 1.10"
  gem "web-console"
end

group :test do
  # TODO: Back to the released gem once the Chrome 158 fix (teamcapybara/capybara#2868) is released
  gem "capybara", github: "teamcapybara/capybara"
  gem "selenium-webdriver"
end
