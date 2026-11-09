# frozen_string_literal: true

class Components::Ui::Pagination < Components::Base
  CONTAINER_CLASSES = "flex items-center justify-between gap-4 px-3 py-2.5 sm:px-5"
  PAGE_CLASSES = "grid size-7 place-items-center rounded-md text-xs text-muted transition-colors focus-ring " \
                 "hover:bg-background hover:text-primary sm:text-sm " \
                 "aria-[current=page]:border aria-[current=page]:border-primary aria-[current=page]:text-primary"

  def initialize(pagy, turbo_frame: nil, **html_options)
    @pagy = pagy
    @turbo_frame = turbo_frame
    @html_options = html_options
  end

  def view_template
    div(**mix({ class: CONTAINER_CLASSES }, @html_options)) do
      p(class: "text-xs text-muted sm:text-sm") do
        t(".summary", from: @pagy.from, to: @pagy.to, count: @pagy.count)
      end

      render_page_selector if page_count > 1
    end
  end

  private

  def render_page_selector
    nav do
      ul(class: "flex items-center gap-1") do
        li { render_step(@pagy.previous, "chevron-left") } if @pagy.previous

        @pagy.data_hash(data_keys: [:series])[:series].each do |item|
          li { item == :gap ? span(class: "text-muted") { "…" } : render_item(item) }
        end

        li { render_step(@pagy.next, "chevron-right") } if @pagy.next
      end
    end
  end

  def render_item(item)
    a(href: @pagy.page_url(item.to_i), class: PAGE_CLASSES, data: link_data,
      aria: { current: ("page" if item.is_a?(String)) }) { item.to_s }
  end

  def render_step(page, icon)
    a(href: @pagy.page_url(page), class: PAGE_CLASSES, data: link_data) do
      render PhlexIcons::Icon.new(icon, class: "size-4")
    end
  end

  def page_count = @pagy.last

  def link_data = { turbo_frame: @turbo_frame, turbo_action: ("advance" if @turbo_frame) }
end
