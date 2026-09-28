# frozen_string_literal: true

source "https://rubygems.org"

gem "importmap-rails"
gem "jbuilder"
gem "pg", "~> 1.1"
gem "propshaft"
gem "puma", ">= 5.0"
gem "rails", "~> 8.1.3", ">= 8.1.3.1"
gem "stimulus-rails"
gem "turbo-rails"

gem "bcrypt", "~> 3.1.7"

gem "tzinfo-data", platforms: [:windows, :jruby]

gem "solid_cable"
gem "solid_cache"
gem "solid_queue"

gem "bootsnap", require: false

gem "kamal", require: false

gem "thruster", require: false

gem "image_processing", "~> 1.2"

gem "json", "< 3"

group :development, :test do
  gem "debug", platforms: [:mri, :windows], require: "debug/prelude"

  gem "pry"

  gem "bundler-audit", require: false

  gem "brakeman", require: false

  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

gem "tailwindcss-rails", "~> 4.6"

gem "phlex-icons-lucide", "~> 2.56"
gem "phlex-rails", "~> 2.4"

gem "factory_bot_rails", "~> 6.5", groups: [:development, :test]
gem "rspec-rails", "~> 8.0", groups: [:development, :test]

gem "rqrcode", "~> 3.2"
