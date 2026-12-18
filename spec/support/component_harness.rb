# frozen_string_literal: true

# Renders Phlex markup on a blank page with the app's JS and CSS,
# so system specs can test Stimulus controllers in isolation.
module ComponentHarness
  class PagesController < ApplicationController
    allow_unauthenticated_access
    cattr_accessor :content

    def show
      render View.new(content:)
    end
  end

  class View < Components::Base
    include Phlex::Rails::Helpers::TurboFrameTag

    def initialize(content:)
      super()
      @content = content
    end

    def view_template
      Components::Layout::Application(render_navigation: false) { instance_exec(&@content) }
    end
  end

  module Helper
    # The block is evaluated inside a Phlex component, use locals instead of `let` to pass data.
    def render_component(&content)
      PagesController.content = content
      visit "/component_harness"
    end
  end
end

Rails.application.routes.append do
  get "component_harness(/*path)" => "component_harness/pages#show"
end
# Routes are already drawn when eager loading (CI), so the appended route needs a reload
Rails.application.reload_routes!

RSpec.configure do |config|
  config.include ComponentHarness::Helper, type: :system

  config.after(:each, type: :system) do
    Capybara.reset_sessions!
    ComponentHarness::PagesController.content = nil
  end
end
