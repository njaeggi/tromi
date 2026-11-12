# frozen_string_literal: true

module Filterable
  extend ActiveSupport::Concern

  class Choice
    def initialize(choices)
      @choices = choices
    end

    def value(param) = @choices.find { it == param }

    def apply(scope, column, value) = scope.where(column => value)
  end

  included do
    class_attribute :available_filters, default: {}, instance_writer: false
  end

  class_methods do
    def filterable_by(**filters)
      self.available_filters = filters
    end
  end

  private

  def filtered(scope)
    current_filters.reduce(scope) do |filtered_scope, (key, value)|
      available_filters.fetch(key).apply(filtered_scope, key, value)
    end
  end

  def current_filters
    @current_filters ||= available_filters.to_h { |key, filter| [key, filter.value(params[key])] }.compact
  end
end
