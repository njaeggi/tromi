# frozen_string_literal: true

class Components::Layout::Header < Components::Base
  def view_template
    header(class: "sticky top-0 z-30 w-full border-b border-border bg-surface/80 backdrop-blur-md") do
      div(class: "flex h-14 items-center justify-between px-4 sm:px-5") do
        div(class: "flex items-center gap-1") do
          render Components::Layout::Menu::Mobile.new
          a(href: root_path,
            class: "text-sm font-semibold tracking-tight text-primary",
            data: { turbo_frame: "main_content" }) do
            "Tromi"
          end
        end

        nav(class: "flex items-center gap-3") do
          render Components::Ui::Button::Action.new(
            session_path,
            title: t("layout.header.sign_out"),
            icon: "log-out",
            method: :delete,
            variant: :outline
          )
        end
      end
    end
  end
end
