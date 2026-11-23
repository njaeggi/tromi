# frozen_string_literal: true

# Every bar links to its own page. Selection styling is driven by aria-current,
# so the current Stimulus controller only has to move the attribute when the
# linked content loads into a turbo frame and the chart stays in place.
class Components::Ui::BarChart < Components::Base
  HEIGHT_CLASSES = "relative h-56"
  GRID_LINE_CLASSES = "absolute inset-x-0 border-t border-border/60"
  POINT_CLASSES = "absolute right-0 translate-y-1/2 whitespace-nowrap text-xs text-muted"
  BARS_CLASSES = "relative flex h-full items-end gap-2 sm:gap-4"
  BAR_COLUMN_CLASSES = "group flex h-full min-w-0 flex-1 items-end justify-center rounded-t-md focus-ring"
  BAR_CLASSES = "relative w-full max-w-12 rounded-t-md bg-secondary-light transition " \
                "group-hover:brightness-95 group-aria-[current=true]:bg-secondary " \
                "motion-safe:animate-bar-grow motion-safe:[animation-delay:var(--bar-delay)]"
  BAR_DELAY_MS = 60
  VALUE_CLASSES = "invisible absolute bottom-full left-1/2 mb-1 -translate-x-1/2 whitespace-nowrap text-xs " \
                  "font-semibold text-primary group-hover:visible group-aria-[current=true]:visible"
  LABEL_CLASSES = "min-w-0 flex-1 truncate text-center text-xs text-muted"

  # rubocop:disable-next Metrics/ParameterLists
  def initialize(x_axis:, y_axis:, data:, links:, selected: nil, turbo_frame: nil, **html_options)
    @x_axis = x_axis
    @y_axis = y_axis
    @data = data
    @links = links
    @selected = selected
    @turbo_frame = turbo_frame
    @html_options = html_options
  end

  def view_template
    div(**mix({ class: "flex gap-3", data: { controller: "current" } }, @html_options)) do
      render_y_axis
      div(class: "min-w-0 flex-1") do
        render_chart_area
        render_x_axis
      end
    end
  end

  private

  def render_y_axis
    div(class: [HEIGHT_CLASSES, "shrink-0"]) do
      span(class: "invisible whitespace-nowrap text-xs") { @y_axis.values.max_by(&:length) }
      @y_axis.each { |value, label| span(class: POINT_CLASSES, style: "bottom: #{percentage(value)}%") { label } }
    end
  end

  def render_x_axis
    div(class: "mt-2 flex gap-2 sm:gap-4") do
      @x_axis.each { |label| span(class: LABEL_CLASSES) { label } }
    end
  end

  def render_chart_area
    div(class: HEIGHT_CLASSES) do
      render_grid_lines
      render_bars
    end
  end

  def render_grid_lines
    @y_axis.each_key { div(class: GRID_LINE_CLASSES, style: "bottom: #{percentage(it)}%") }
  end

  def render_bars
    div(class: BARS_CLASSES) do
      @data.each_with_index { |value, index| render_bar(value, index) }
    end
  end

  def render_bar(value, index)
    a(
      href: @links[index],
      class: BAR_COLUMN_CLASSES,
      style: "--bar-delay: #{index * BAR_DELAY_MS}ms",
      aria: { current: ("true" if index == @selected) },
      data: {
        turbo_frame: @turbo_frame,
        turbo_action: ("advance" if @turbo_frame),
        current_target: "item",
        action: "current#select"
      }
    ) do
      div(class: BAR_CLASSES, style: "height: #{percentage(value)}%") { span(class: VALUE_CLASSES) { value } }
    end
  end

  def percentage(value) = (value.to_d / @y_axis.keys.max * 100).round(2).to_f
end
