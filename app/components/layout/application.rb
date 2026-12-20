# frozen_string_literal: true

class Components::Layout::Application < Components::Base
  include Phlex::Rails::Helpers::CSRFMetaTags
  include Phlex::Rails::Helpers::CSPMetaTag
  include Phlex::Rails::Helpers::StyleSheetLinkTag
  include Phlex::Rails::Helpers::JavaScriptImportmapTags

  register_value_helper :authenticated?

  def initialize(render_navigation: true, requires_reload: false)
    @render_navigation = render_navigation
    @requires_reload = requires_reload
  end

  def view_template(&)
    doctype

    html(lang: I18n.locale) do
      render_head
      body(class: "flex min-h-dvh flex-col bg-background text-primary") { render_body(&) }
    end
  end

  private

  def render_head
    head do
      title { "Tromi" }
      meta(name: "viewport", content: "width=device-width,initial-scale=1")
      meta(name: "apple-mobile-web-app-capable", content: "yes")
      meta(name: "application-name", content: "Tromi")
      meta(name: "mobile-web-app-capable", content: "yes")
      meta(name: "turbo-visit-control", content: "reload") if @requires_reload
      csrf_meta_tags
      csp_meta_tag

      link(rel: "icon", href: "/icon.png", type: "image/png")
      link(rel: "icon", href: "/icon.svg", type: "image/svg+xml")
      link(rel: "apple-touch-icon", href: "/icon.png")

      stylesheet_link_tag :app, "data-turbo-track": "reload"
      javascript_importmap_tags
    end
  end

  def render_body(&)
    Layout::Header(render_navigation: navigation?)

    if navigation?
      div(class: "flex flex-1") do
        render Components::Layout::Menu::LeftNav.new
        main(class: "flex-1 min-w-0") do
          div(class: "px-4 py-4 sm:px-6 sm:py-6", &)
        end
      end
    else
      main(class: "flex flex-1 flex-col px-4", &)
    end
  end

  def navigation? = @render_navigation && authenticated?
end
