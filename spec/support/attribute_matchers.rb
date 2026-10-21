# frozen_string_literal: true

# This is just to remove a lot of clutter for matchers for component testing
# Before we had todo a lot of stuff like this
# have_selector("button[data-turbo-confirm=\"Sure?\"]")
#
# This module just extends capybaras have_element matcher to also take nested attributes (data and aria) so
# we can write matchers the same way we would in phlex components
# have_element(:button, data: { turbo_confirm: "Sure?" })
module AttributeMatchers
  NESTED_ATTRIBUTES = [:data, :aria].freeze

  def have_element(locator = nil, **options, &)
    super(locator, **flatten_nested_attributes(options), &)
  end

  private

  def flatten_nested_attributes(options)
    options.each_with_object({}) do |(key, value), attributes|
      if NESTED_ATTRIBUTES.include?(key) && value.is_a?(Hash)
        value.each do |name, nested_value| 
          attributes[:"#{key}-#{name.to_s.dasherize}"] = nested_value
        end
      else
        attributes[key] = value
      end
    end
  end
end

Capybara::RSpecMatchers.prepend(AttributeMatchers)
