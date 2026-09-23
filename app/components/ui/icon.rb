# frozen_string_literal: true

class Components::Ui::Icon < Components::Base
  ICONS_PATH = Rails.root.join("app/assets/images/icons")

  def initialize(name)
    @name = name
  end

  def view_template
    raw safe(svg_markup)
  end

  private

  def svg_markup
    Rails.cache.fetch("icon/#{@name}") { ICONS_PATH.join("#{@name}.svg").read }
  end
end
