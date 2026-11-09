# frozen_string_literal: true

require "pagy/classes/request"

module PagyHelper
  def build_pagy(path: "/", params: {}, **)
    Pagy::Offset.new(request: Pagy::Request.new(request: { base_url: "", path:, params: }), **)
  end
end

RSpec.configure do |config|
  config.include PagyHelper, file_path: %r{spec/components/}
end
