# frozen_string_literal: true

class Components::Layout::Header < Components::Base
  def view_template
    header(class: "w-full bg-white border-b border-primary/10") do
      div(class: "flex items-center justify-between h-14 pl-[22px] pr-5") do
        a(href: root_path, class: "text-sm font-semibold tracking-tight text-primary") { "Tromi" }

        nav(class: "flex items-center gap-3") do
          render Components::Ui::ActionButton.new(
            session_path,
            title: t("layout.header.sign_out"),
            method: :delete,
            class: "-mr-2.5"
          )
        end
      end
    end
  end
end
