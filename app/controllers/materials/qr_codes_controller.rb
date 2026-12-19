# frozen_string_literal: true

class Materials::QrCodesController < ApplicationController
  def index
    send_labels Material.order(:name), filename: "material-qr-codes.pdf"
  end

  def show
    send_labels [material], filename: "#{material.sku}-qr.pdf"
  end

  private

  def send_labels(materials, filename:)
    pdf = Pdfs::Materials::QrCodes.new(materials) { |material| new_material_deduction_url(material) }

    send_data pdf.render, type: "application/pdf",
                          disposition: "attachment",
                          filename:
  end

  def material = @material ||= Material.find(params.expect(:material_id))
end
