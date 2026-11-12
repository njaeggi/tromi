# frozen_string_literal: true

class Components::Ui::TableFilters < Components::Base
  def initialize(current_filters)
    @current_filters = current_filters
  end

  def view_template
    div(class: "mb-4 flex flex-wrap items-end gap-4") { yield self }
  end

  def pills(key, options)
    render Components::Ui::Filter::PillFilter.new(
      key:,
      options:,
      value: @current_filters[key],
      turbo_frame: Components::Ui::Table::FRAME_ID
    )
  end
end
