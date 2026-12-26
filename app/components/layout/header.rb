# frozen_string_literal: true

class Components::Layout::Header < Components::Base
  def initialize(render_navigation: true)
    @render_navigation = render_navigation
  end

  def view_template
    header(class: "sticky top-0 z-30 w-full border-b border-border bg-surface/80 backdrop-blur-md") do
      div(class: "flex h-14 items-center justify-between px-4 sm:px-5") do
        div(class: "flex items-center gap-1") do
          render Components::Layout::Menu::Mobile.new if @render_navigation
          render_title
        end

        render_actions if @render_navigation
      end
    end
  end

  private

  def render_title
    a(
      href: root_path,
      class: "flex items-center text-lg font-semibold tracking-tight text-primary",
      data: { turbo_frame: ("main_content" if @render_navigation) }
    ) do
      Layout::Logo(class: "size-10")
      span { "Tromi" }
    end
  end

  def render_actions
    nav(class: "flex items-center gap-3") do
      Ui::Button(
        href: session_path,
        title: t("layout.header.sign_out"),
        icon: "log-out",
        method: :delete,
        variant: :outline
      )
    end
  end
end
