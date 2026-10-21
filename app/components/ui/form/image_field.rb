# frozen_string_literal: true

class Components::Ui::Form::ImageField < Components::Ui::Form::Field
  FIELD_CLASSES = "group relative flex h-32 w-56 cursor-pointer items-center justify-center overflow-hidden " \
                  "rounded-lg border bg-surface shadow-xs transition-all duration-150"
  PLACEHOLDER_CLASSES = "flex flex-col items-center gap-1.5 text-sm font-medium text-muted group-hover:text-primary"
  PREVIEW_CLASSES = "size-full bg-white object-contain p-2"
  OVERLAY_CLASSES = "absolute inset-0 flex items-center justify-center gap-1.5 bg-black/50 text-sm font-medium " \
                    "text-white opacity-0 transition-opacity group-hover:opacity-100"

  def initialize(**)
    super(accept: Rails.configuration.x.uploads.image_content_types.join(","), **)
  end

  private

  def render_input
    div(data: { controller: "image-field" }) do
      label(for: @form.field_id(@attribute), class: field_classes) do
        render_placeholder
        render_preview
      end
      @form.file_field(@attribute, **@html_options,
                       class: "sr-only", data: { image_field_target: "input", action: "image-field#preview" })
    end
  end

  def render_hint
    @hint ||= t("components.ui.form.image_field.hint")
    super
  end

  def render_placeholder
    div(class: PLACEHOLDER_CLASSES, hidden: preview_url.present?,
        data: { image_field_target: "placeholderContainer" }) do
      render PhlexIcons::Icon.new("image-plus", class: "size-6")
      span { t("components.ui.form.image_field.select") }
    end
  end

  def render_preview
    div(class: "size-full", hidden: preview_url.nil?, data: { image_field_target: "previewContainer" }) do
      img(src: preview_url, alt: default_label, class: PREVIEW_CLASSES,
          data: { image_field_target: "previewImage" })
      div(class: OVERLAY_CLASSES) do
        render PhlexIcons::Icon.new("pencil", class: "size-4")
        plain t("components.ui.form.image_field.change")
      end
    end
  end

  def preview_url
    attachment = @form.object&.public_send(@attribute)
    return unless attachment&.attached?

    @preview_url ||= rails_blob_path(attachment, disposition: "inline")
  end

  def field_classes
    [FIELD_CLASSES, errors.empty? ? VALID_INPUT_CLASSES : INVALID_INPUT_CLASSES].join(" ")
  end
end
