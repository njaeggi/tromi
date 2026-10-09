# frozen_string_literal: true

require "io/console"

namespace :users do
  desc "Create a user"
  task create: :environment do
    email = ENV.fetch("EMAIL") do
      print "E-Mail: "
      $stdin.gets.to_s.chomp
    end

    password, password_confirmation = if ENV.key?("PASSWORD")
                                        [ENV.fetch("PASSWORD"), ENV.fetch("PASSWORD")]
                                      else
                                        [$stdin.getpass("Password: "), $stdin.getpass("Confirm password: ")]
                                      end

    user = User.new(email_address: email, password:, password_confirmation:)
    abort user.errors.full_messages.to_sentence unless user.save

    puts "Created user #{user.email_address}"
  end
end
