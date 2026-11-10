# frozen_string_literal: true

module Orderable
  extend ActiveSupport::Concern

  DIRECTIONS = ["asc", "desc"].freeze

  CurrentOrder = Data.define(:key, :direction) do
    def ordered_by?(column) = key == column

    def next_direction(column) = ordered_by?(column) && direction == "asc" ? "desc" : "asc"
  end

  included do
    class_attribute :orderable_columns, :default_order, instance_writer: false

    delegate :direction, to: :current_order, prefix: :order, private: true
  end

  class_methods do
    def orderable_by(default:, **columns)
      self.orderable_columns = columns
      self.default_order = CurrentOrder.new(key: default.first, direction: default.last.to_s)
    end
  end

  private

  def ordered(scope)
    if order_column.is_a?(Hash)
      association, column = order_column.first
      scope.joins(association)
           .merge(scope.reflect_on_association(association).klass.order(column => order_direction))
           .order(id: order_direction)
    else
      scope.order(order_column => order_direction, id: order_direction)
    end
  end

  def order_column = orderable_columns.fetch(current_order.key)

  def current_order
    @current_order ||= if requested_order_attribute
                         CurrentOrder.new(key: requested_order_attribute, direction: requested_direction)
                       else
                         default_order
                       end
  end

  def requested_order_attribute = orderable_columns.keys.find { it.to_s == params[:order] }

  def requested_direction = DIRECTIONS.include?(params[:order_direction]) ? params[:order_direction] : "asc"
end
