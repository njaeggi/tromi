# frozen_string_literal: true

class Views::Materials::Edit < Views::Base
  def initialize(material:)
    @material = material
  end

  def view_template
    Ui::PageHeader(title: t(".title"), back_path: materials_path, back_title: t("layout.menu.materials"))

    Materials::Form(
      material: @material,
      path: material_path(@material)
    )
  end
end
