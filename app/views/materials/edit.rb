# frozen_string_literal: true

class Views::Materials::Edit < Views::Base
  def initialize(material:)
    @material = material
  end

  def view_template
    div(class: "mb-6") do
      a(href: materials_path, class: "mb-2 inline-flex items-center gap-1 text-sm text-muted " \
                                     "transition-colors hover:text-primary") do
        span(class: "size-4") { render PhlexIcons::Icon.new("arrow-left") }
        plain t("layout.left_nav.materials")
      end
      h1(class: "text-2xl font-semibold tracking-tight") { t(".title") }
    end

    render Components::Materials::Form.new(
      material: @material,
      path: material_path(@material)
    )
  end
end
