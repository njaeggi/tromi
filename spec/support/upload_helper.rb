# frozen_string_literal: true

module UploadHelper
  def fixture_upload(name, content_type)
    Rack::Test::UploadedFile.new(Rails.root.join("spec/fixtures/files", name), content_type)
  end
end

RSpec.configure do |config|
  config.include UploadHelper
end
