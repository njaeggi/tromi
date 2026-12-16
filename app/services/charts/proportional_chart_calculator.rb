# frozen_string_literal: true

# Splits items into slices of a circle by their value
# With more items than `max_slices`, the remaining ones are merged into one "other" slice.
class Charts::ProportionalChartCalculator
  Slice = Data.define(:item, :start, :share) do
    def other? = item.nil?

    def middle = start + (share / 2)

    def middle_point(center:, radius:)
      angle = middle / 100.0 * 2 * Math::PI
      [(center + (radius * Math.sin(angle))).round(2), (center - (radius * Math.cos(angle))).round(2)]
    end
  end

  def initialize(items, value:, max_slices:)
    @items = items
    @value = value
    @max_slices = max_slices
  end

  def sliced_items = @items.size > @max_slices ? @items.first(@max_slices - 1) : @items

  def slices
    return [] if total.zero?

    start = 0
    slice_values.map do |item, value|
      slice = Slice.new(item:, start: percentage(start), share: percentage(value))
      start += value
      slice
    end
  end

  private

  def slice_values
    values = sliced_items.map { [it, it.public_send(@value)] }
    values << [nil, sum(other_items)] if other_items.any?
    values
  end

  def other_items = @items.drop(sliced_items.size)

  def total = @total ||= sum(@items)

  def sum(items) = items.sum { it.public_send(@value) }

  def percentage(value) = (value.to_d / total * 100).round(2).to_f
end
