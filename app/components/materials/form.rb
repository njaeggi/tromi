# frozen_string_literal: true

class Components::Materials::Form < Components::Base
  FIELDS = {
    "Material::Fabric" => [
      [ :hidden_field, :type ],
      [ :text_field, :name ],
      [ :text_field, :sku ],
      [ :text_field, :composition ],
      [ :number_field, :quantity, { step: "0.05" } ],
      [ :number_field, :unit_cost, { step: "0.05" } ],
      [ :number_field, :width, { step: "1" } ],
      [ :number_field, :weight ]
    ],
    "Material::Ribbon" => [
      [ :hidden_field, :type ],
      [ :text_field, :name ],
      [ :text_field, :sku ],
      [ :text_field, :composition ],
      [ :number_field, :quantity, { step: "0.05" } ],
      [ :number_field, :unit_cost, { step: "0.05" } ],
      [ :number_field, :width, { step: "1" } ]
    ],
    "Material::Thread" => [
      [ :hidden_field, :type ],
      [ :text_field, :name ],
      [ :text_field, :sku ],
      [ :text_field, :composition ],
      [ :number_field, :quantity, { step: "0.05" } ],
      [ :number_field, :unit_cost, { step: "0.05" } ],
      [ :number_field, :weight ]
    ],
    "Material::Trim" => [
      [ :hidden_field, :type ],
      [ :text_field, :name ],
      [ :text_field, :sku ],
      [ :number_field, :quantity, { step: "0.05" } ],
      [ :number_field, :unit_cost, { step: "0.05" } ]
    ]
  }.freeze

  def initialize(material:, path:)
    @material = material
    @path = path
  end

  def view_template
    render Components::Ui::BasicForm.new(model: @material, path: @path, scope: "material") do |form|
      fields.each { |kind, attribute, html_options| form.public_send(kind, attribute, **(html_options || {})) }

      form.submit I18n.t("global.save")
    end
  end

  private

  def fields
    FIELDS.fetch(@material.type)
  end
end
