# frozen_string_literal: true

class Components::Dashboard::MonthOverview < Components::Base
  include Phlex::Rails::Helpers::TurboFrameTag

  FRAME_ID = "month_overview"

  def initialize(material_totals:)
    @material_totals = material_totals
  end

  def view_template
    turbo_frame_tag(FRAME_ID, class: "flex flex-col gap-6") do
      Consumptions::MaterialBreakdown(materials: @material_totals)
    end
  end
end
