# frozen_string_literal: true

class Views::Materials::Index < Views::Base
  def initialize(materials:, current_order: nil, current_filters: {})
    @materials = materials
    @current_order = current_order
    @current_filters = current_filters
  end

  def view_template
    Ui::PageHeader(title: t(".title")) do
      render_qr_codes_button
      render_new_material_button
    end

    Materials::Table(
      materials: @materials,
      current_order: @current_order,
      current_filters: @current_filters
    )
  end

  private

  def render_qr_codes_button
    Ui::Button(
      href: qr_codes_materials_path,
      title: t(".qr_codes"),
      icon: "qr-code",
      variant: :outline,
      data: { turbo: "false" }
    )
  end

  def render_new_material_button
    Ui::Dropdown(title: t("global.new"), icon: "plus") do |menu|
      Material::TYPES.each do |type|
        menu.link_item(type.constantize.model_name.human, new_material_path(type:))
      end
    end
  end
end
