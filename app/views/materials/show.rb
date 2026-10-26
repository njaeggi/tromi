# frozen_string_literal: true

class Views::Materials::Show < Views::Base
  def initialize(material:)
    @material = material
  end

  def view_template
    div(class: "mb-6") do
      Ui::Button::Back(materials_path, title: t("layout.menu.materials"), class: "mb-2")

      div(class: "flex items-end justify-between gap-4") do
        h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { @material.to_s }

        div(class: "flex items-center gap-2") do
          Ui::Button::Edit(edit_material_path(@material), title: t("global.edit"))
          Ui::Button::Menu(icon: "ellipsis", variant: :outline, chevron: false) do |menu|
            menu.destroy_item(material_path(@material))
          end
        end
      end
    end

    render_stats
  end

  private

  def render_stats
    div(class: "grid grid-cols-2 gap-4 lg:grid-cols-4") do
      render_stat(:quantity) { render_quantity }
      render_stat(:unit_cost) { number_to_currency(@material.unit_cost) }
      render_stat(:stock_value) { number_to_currency(@material.stock_value) }
    end
  end

  def render_stat(key, &)
    Ui::Card(title: t(".stats.#{key}.title")) do
      div(class: "text-lg font-semibold tracking-tight text-primary", &)
    end
  end

  def render_quantity
    plain number_with_precision(@material.quantity, strip_insignificant_zeros: true)
    whitespace
    span(class: "text-sm font-normal text-muted") { human_unit(@material.quantity_unit) }
  end
end
