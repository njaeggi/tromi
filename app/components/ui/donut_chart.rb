# frozen_string_literal: true

class Components::Ui::DonutChart < Components::Base
  include Phlex::Rails::Helpers::NumberToPercentage

  COLORS = [
    "text-secondary",
    "text-secondary/80",
    "text-secondary/65",
    "text-secondary/50",
    "text-secondary/35"
  ].freeze
  OTHER_COLOR = "text-muted/40"

  RADIUS = 16
  STROKE_WIDTH = 6
  CENTER = RADIUS + STROKE_WIDTH
  SHARE_RADIUS = RADIUS + (STROKE_WIDTH / 2) + 2.5
  GAP = 0.5

  SEGMENT_CLASSES = "transition group-hover:brightness-95 motion-safe:animate-donut-grow"
  SHARE_CLASSES = "invisible fill-primary text-[1.75px] font-semibold group-hover:visible"
  CENTER_CLASSES = "pointer-events-none absolute inset-0 flex flex-col items-center justify-center text-center"
  HEADER_CELL_CLASSES = "border-b border-border px-3 pb-2 text-xs font-medium uppercase tracking-wider text-muted " \
                        "first:pl-0 last:pr-0"
  CELL_CLASSES = "px-3 py-2.5 first:pl-0 last:pr-0"

  Column = Data.define(:header, :html_options, :content)

  def initialize(records, value:, center_label:, center_value:, other_label:)
    @records = records
    @value = value
    @center_label = center_label
    @center_value = center_value
    @other_label = other_label
    @columns = []
  end

  def view_template(&)
    vanish(self, &)

    div(class: "flex flex-col items-center gap-6 lg:flex-row") do
      render_chart
      render_legend
    end
  end

  def column(header, **html_options, &content)
    @columns << Column.new(header:, html_options:, content:)
  end

  private

  def render_chart
    div(class: "relative aspect-square w-full max-w-80 shrink-0") do
      svg(viewBox: "0 0 #{CENTER * 2} #{CENTER * 2}", class: "size-full overflow-visible") do |svg|
        render_circle(svg, class: "text-border/60")
        render_segments(svg)
      end
      div(class: CENTER_CLASSES) do
        span(class: "text-xs text-muted") { @center_label }
        span(class: "font-semibold text-primary") { @center_value }
      end
    end
  end

  def render_segments(svg)
    calculator.slices.each_with_index { |slice, index| render_segment(svg, slice, index) }
  end

  def render_segment(svg, slice, index)
    svg.g(class: "group") do
      render_circle(
        svg,
        class: [slice.other? ? OTHER_COLOR : COLORS[index], SEGMENT_CLASSES],
        stroke_dasharray: "#{[slice.share - GAP, 0].max} 100",
        stroke_dashoffset: -slice.start,
        style: "animation-delay: #{index * 120}ms"
      )
      render_share_label(svg, slice)
    end
  end

  def render_share_label(svg, slice)
    x, y = slice.middle_point(center: CENTER, radius: SHARE_RADIUS)

    svg.text(x:, y:, text_anchor: "middle", dominant_baseline: "central", class: SHARE_CLASSES) do
      share = number_to_percentage(slice.share, precision: 0)
      slice.other? ? "#{@other_label} #{share}" : share
    end
  end

  def render_circle(svg, **)
    svg.circle(
      cx: CENTER,
      cy: CENTER,
      r: RADIUS,
      fill: "none",
      stroke: "currentColor",
      stroke_width: STROKE_WIDTH,
      pathLength: 100,
      transform: "rotate(-90 #{CENTER} #{CENTER})",
      **
    )
  end

  def render_legend
    div(class: "w-full min-w-0 overflow-x-auto") do
      table(class: "w-full border-collapse text-left text-xs sm:text-sm") do
        thead do
          tr do
            th(class: HEADER_CELL_CLASSES)
            @columns.each { |column| th(**mix({ class: HEADER_CELL_CLASSES }, column.html_options)) { column.header } }
          end
        end
        tbody do
          calculator.sliced_items.zip(COLORS).each { |record, color| render_legend_row(record, color) }
        end
      end
    end
  end

  def render_legend_row(record, color)
    tr(class: "not-last:border-b border-border/60") do
      td(class: "w-3 py-2.5") { div(class: ["size-3 rounded-xs bg-current", color]) }
      @columns.each { |column| td(**mix({ class: CELL_CLASSES }, column.html_options)) { column.content.call(record) } }
    end
  end

  def calculator
    @calculator ||= Charts::ProportionalChartCalculator.new(@records, value: @value, max_slices: COLORS.size)
  end
end
