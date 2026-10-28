# frozen_string_literal: true

class Components::Ui::PageHeader < Components::Base
  def initialize(title:, subtitle: nil, back_path: nil, back_title: nil, **html_options)
    @title = title
    @subtitle = subtitle
    @back_path = back_path
    @back_title = back_title
    @html_options = html_options
  end

  def view_template(&)
    header(**mix({ class: "mb-6" }, @html_options)) do
      Ui::Button(href: @back_path, title: @back_title, icon: "arrow-left", variant: :plain, class: "mb-2") if @back_path

      div(class: "flex items-end justify-between gap-4") do
        div do
          h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { @title }
          p(class: "mt-1 text-xs text-muted sm:text-sm") { @subtitle } if @subtitle
        end

        div(class: "flex items-center gap-2", &) if block_given?
      end
    end
  end
end
