# frozen_string_literal: true

FactoryBot.define do
  factory :setting do
    label_name { "Tromi" }
    label_code { "TRM" }
    product_sku_pattern { "PRODUCT-{sku_number}" }
    brand_logo { Rack::Test::UploadedFile.new(Rails.root.join("spec/fixtures/files/logo.png"), "image/png") }
  end
end
