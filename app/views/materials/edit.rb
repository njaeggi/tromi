# frozen_string_literal: true

class Views::Materials::Edit < Views::Base
  def initialize(material:)
    @material = material
  end

  def view_template
    div(class: "mb-6") do
      render Components::Ui::Button::Back.new(materials_path, title: t("layout.left_nav.materials"), class: "mb-2")
      h1(class: "text-2xl font-semibold tracking-tight") { t(".title") }
    end

    render Components::Materials::Form.new(
      material: @material,
      path: material_path(@material)
    )
  end
end
