# frozen_string_literal: true

class Materials::QrCodesController < ApplicationController
  def show
    send_data qr_code_svg, type: "image/svg+xml",
                           disposition: "attachment",
                           filename: "#{material.sku}-qr.svg"
  end

  private

  def qr_code_svg
    RQRCode::QRCode.new(deduct_url(material)).as_svg(module_size: 8, fill: "fff", standalone: true, use_path: true)
  end

  def material = @material ||= Material.find(params.expect(:material_id))
end
