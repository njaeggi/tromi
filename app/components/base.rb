# frozen_string_literal: true

class Components::Base < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::ButtonTo
  include Phlex::Rails::Helpers::FormWith
  include Phlex::Rails::Helpers::L
  include Phlex::Rails::Helpers::NumberToCurrency
  include Phlex::Rails::Helpers::NumberWithPrecision
  include Phlex::Rails::Helpers::Translate
  include UnitHelper
  include TimestampHelper
  include CountryHelper
  include Components::Helpers::Units

  if Rails.env.development?
    def before_template
      comment { "Before #{self.class.name}" }
      super
    end
  end
end
