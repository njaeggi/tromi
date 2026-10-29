# frozen_string_literal: true

FactoryBot.define do
  factory :setting do
    brand_name { "Tromi" }
    brand_code { "TRM" }
    brand_legal_name { "Tromi" }
    brand_email { "info@tromi.ch" }
    product_sku_pattern { "PRODUCT-{sku_number}" }
    brand_logo { Rack::Test::UploadedFile.new(Rails.root.join("spec/fixtures/files/logo.png"), "image/png") }
  end
end
