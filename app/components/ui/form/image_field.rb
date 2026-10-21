# frozen_string_literal: true

class Components::Ui::Form::ImageField < Components::Ui::Form::Field
  FIELD_CLASSES = "input-field group relative flex h-32 w-56 cursor-pointer items-center justify-center " \
                  "overflow-hidden data-dragover:border-dashed data-dragover:border-secondary " \
                  "data-dragover:ring-4 data-dragover:ring-secondary/10"
  PLACEHOLDER_CLASSES = "flex flex-col items-center gap-1.5 text-sm font-medium text-muted group-hover:text-primary"
  DROP_OVERLAY_CLASSES = "pointer-events-none absolute inset-0 hidden flex-col items-center justify-center gap-1.5 " \
                         "bg-surface text-sm font-medium text-secondary group-data-dragover:flex"
  PREVIEW_CLASSES = "size-full bg-white object-contain p-2"
  OVERLAY_CLASSES = "absolute inset-0 flex items-center justify-center gap-1.5 bg-black/50 text-sm font-medium " \
                    "text-white opacity-0 transition-opacity group-hover:opacity-100"
  FILE_INPUT_DATA = { image_field_target: "input", action: "image-field#preview" }.freeze
  DROP_ZONE_DATA = {
    image_field_target: "dropZone",
    action: "dragover->image-field#dragOver dragleave->image-field#dragLeave drop->image-field#drop"
  }.freeze

  def initialize(**)
    super(accept: Rails.configuration.x.uploads.image_content_types.join(","), **)
  end

  private

  def render_input
    div(data: { controller: "image-field" }) do
      label(for: @form.field_id(@attribute), class: [FIELD_CLASSES, validation_classes], data: DROP_ZONE_DATA) do
        render_placeholder
        render_preview
        render_drop_overlay
      end
      @form.file_field(@attribute, **mix({ class: "sr-only", data: FILE_INPUT_DATA }, @html_options))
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

  def render_drop_overlay
    div(class: DROP_OVERLAY_CLASSES) do
      render PhlexIcons::Icon.new("upload", class: "size-6")
      span { t("components.ui.form.image_field.drop") }
    end
  end

  def preview_url
    attachment = @form.object&.public_send(@attribute)
    return unless attachment&.attached?

    @preview_url ||= rails_blob_path(attachment, disposition: "inline")
  end
end
