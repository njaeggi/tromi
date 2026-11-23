# frozen_string_literal: true

class Components::Dashboard::MonthOverview < Components::Base
  include Phlex::Rails::Helpers::TurboFrameTag

  FRAME_ID = "month_overview"

  def initialize(month_cost:)
    @month_cost = month_cost
  end

  def view_template
    turbo_frame_tag(FRAME_ID) do
      div(class: "grid gap-4 sm:grid-cols-2") do
        render_stat(:month_cost, number_to_currency(@month_cost))
      end
    end
  end

  private

  def render_stat(key, value)
    Ui::Card(title: t(".#{key}.title")) do
      div(class: "text-2xl font-semibold tracking-tight text-primary") { value }
    end
  end
end
