# frozen_string_literal: true

namespace :i18n do
  desc "Check that all models, attributes and associations are translated"
  task check_models: :environment do
    missing_keys = ModelTranslationCheck.new.missing_keys
    abort "Missing model translations:\n#{missing_keys.map { "  #{it}" }.join("\n")}" if missing_keys.any?

    puts "All model translations present"
  end
end
