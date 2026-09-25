# frozen_string_literal: true

class Views::Materials::Edit < Views::Base
  def initialize(material:)
    @material = material
  end

  def view_template
    div(class: "mb-6") do
      h1(class: "text-2xl font-semibold") { t(".title") }
    end

    render Components::Materials::Form.new(
      material: @material,
      path: material_path(@material)
    )
  end
end
