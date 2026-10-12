# frozen_string_literal: true

class Components::Layout::LeftNav < Components::Base
  include Components::Layout::MenuItems

  def view_template
    nav(class: "hidden w-60 shrink-0 border-r border-border px-3 pt-6 pb-4 lg:block",
        data: { turbo_frame: "main_content" }) do
      ul(class: "sticky top-20 flex flex-col gap-1") { render_menu_items }
    end
  end
end
