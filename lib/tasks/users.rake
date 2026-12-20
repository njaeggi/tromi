# frozen_string_literal: true

require "io/console"

namespace :users do # rubocop:disable Metrics/BlockLength
  desc "Create a user"
  task create: :environment do # rubocop:disable Metrics/BlockLength
    email = ENV.fetch("EMAIL") do
      print "E-Mail: "
      $stdin.gets.to_s.chomp
    end

    first_name = ENV.fetch("FIRST_NAME") do
      print "First name: "
      $stdin.gets.to_s.chomp
    end

    last_name = ENV.fetch("LAST_NAME") do
      print "Last name: "
      $stdin.gets.to_s.chomp
    end

    password, password_confirmation = if ENV.key?("PASSWORD")
                                        [ENV.fetch("PASSWORD"), ENV.fetch("PASSWORD")]
                                      else
                                        [$stdin.getpass("Password: "), $stdin.getpass("Confirm password: ")]
                                      end

    user = User.new(
      email_address: email,
      first_name:,
      last_name:,
      password:,
      password_confirmation:
    )
    abort user.errors.full_messages.to_sentence unless user.save

    puts "Created user #{user.email_address}"
  end
end
