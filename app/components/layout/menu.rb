# frozen_string_literal: true

class Components::Layout::Menu < Components::Base
  include Phlex::Rails::Helpers::Request

  ITEMS = [
    { i18n_key: :dashboard, path: :root_path, icon: "layout-dashboard" },
    { i18n_key: :materials, path: :materials_path, icon: "boxes" },
    { i18n_key: :collections, path: :collections_path, icon: "shirt" },
    { i18n_key: :transactions, path: :quantity_logs_path, icon: "arrow-down-up" }
  ].freeze

  BOTTOM_ITEMS = [
    { i18n_key: :users, path: :users_path, icon: "users" },
    { i18n_key: :settings, path: :edit_settings_path, icon: "settings" }
  ].freeze

  # We use turbo:load to update the menu active state because the menu itself is
  # rarely rerendered when using the app itself due to everything being rendered
  # through a turbo frame.
  #
  # We can't use connect() on the menu_controller for this case because that only triggers
  # when the controller is added to the DOM
  # The controller sits on the menu so outside the frame and is not "readded" on each page
  # load
  CONTROLLER_ACTIONS = "turbo:load@document->menu#update"

  def view_template
    raise NotImplementedError, "#{self.class} must implement #view_template"
  end

  private

  def render_items = render_links(ITEMS)

  def render_bottom_items = render_links(BOTTOM_ITEMS)

  def render_version
    a(href: Rails.configuration.x.changelog_url,
      target: "_blank",
      rel: "noopener noreferrer",
      class: "block rounded-lg px-2.5 text-xs text-muted transition-colors hover:text-primary focus-ring") do
      t("layout.menu.version", version: Rails.configuration.x.version)
    end
  end

  def render_links(items)
    items.each do |item|
      li { render link_for(item) }
    end
  end

  def link_for(item)
    path = public_send(item[:path])

    Components::Layout::Menu::Link.new(
      title: t("layout.menu.#{item[:i18n_key]}"),
      href: path,
      icon: item[:icon],
      active: active?(path)
    )
  end

  # Renders the active link on full page loads
  # turbo:load only fires once all assets are loaded which adds a small delay
  # Essentially the active link is reset by the turbo:load again as soon as
  # the page is fully loaded but I have not found a better way to get rid of the
  # flickering in the frames before the page is fully loaded
  def active?(path) = request.path == path || request.path.start_with?("#{path}/")
end
