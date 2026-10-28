# frozen_string_literal: true

class Components::Ui::Dialog < Components::Base
  CLASSES = "rounded-corner m-auto w-[calc(100%-2rem)] max-w-md text-primary backdrop:bg-primary/40"
  HEADER_CLASSES = "flex items-start justify-between gap-4 border-b border-border px-4 py-3 sm:px-5 sm:py-4"
  BODY_CLASSES = "p-4 text-sm sm:p-5"
  FOOTER_CLASSES = "flex justify-end gap-2 rounded-b-2xl border-t border-border bg-background px-4 py-3 sm:px-5"

  def initialize(title:, subtitle: nil, **html_options)
    @title = title
    @subtitle = subtitle
    @html_options = html_options
  end

  def view_template
    dialog(**mix(dialog_options, @html_options)) do
      render_header
      yield self if block_given?
    end
  end

  def body(&)
    div(class: BODY_CLASSES, &)
  end

  def footer(&)
    super(class: FOOTER_CLASSES, &)
  end

  private

  def dialog_options
    { class: CLASSES, data: { controller: "dialog", action: "click->dialog#closeOnBackdrop" } }
  end

  def render_header
    div(class: HEADER_CLASSES) do
      div do
        h2(class: "text-base font-semibold text-primary") { @title }
        p(class: "mt-0.5 text-xs text-muted") { @subtitle } if @subtitle
      end

      Ui::Button::Plain(
        icon: "x",
        variant: :plain,
        data: { action: "dialog#close" }
      )
    end
  end
end
