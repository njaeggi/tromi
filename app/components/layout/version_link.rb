# frozen_string_literal: true

class Components::Layout::VersionLink < Components::Base
  CLASSES = "rounded-lg text-xs text-muted transition-colors hover:text-primary focus-ring"

  def initialize(**html_options)
    @html_options = html_options
  end

  def view_template
    a(
      href: Rails.configuration.x.changelog_url,
      target: "_blank",
      rel: "noopener noreferrer",
      **mix({ class: CLASSES }, @html_options)
    ) { t(".title", version: Rails.configuration.x.version) }
  end
end
