# frozen_string_literal: true

class Components::Ui::Filter::PillFilter < Components::Ui::Filter
  include Phlex::Rails::Helpers::URLFor
  include Phlex::Rails::Helpers::Request

  PILLS_CLASSES = "flex flex-wrap gap-2"
  PILL_CLASSES = "block rounded-full border border-border px-3 py-1 text-sm focus-ring hover:border-primary/40 " \
                 "aria-[current=true]:border-primary aria-[current=true]:bg-primary " \
                 "aria-[current=true]:text-primary-foreground"

  def initialize(key:, options:, value: nil, turbo_frame: nil)
    @options = options
    @turbo_frame = turbo_frame
    super(key:, value:)
  end

  private

  def render_input
    div(class: PILLS_CLASSES) do
      render_pill(t("global.all"), nil)

      @options.each { |title, value| render_pill(title, value) }
    end
  end

  def render_pill(title, value)
    a(
      href: pill_url(value),
      class: PILL_CLASSES,
      data: link_data,
      aria: { current: ("true" if value == @value) }
    ) { title }
  end

  # A new filter always removes the page param
  def pill_url(value)
    url_for(request.query_parameters.merge(@key => value, page: nil))
  end

  def link_data = { turbo_frame: @turbo_frame, turbo_action: ("advance" if @turbo_frame) }
end
