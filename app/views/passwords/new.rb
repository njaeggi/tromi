# frozen_string_literal: true

class Views::Passwords::New < Views::Base
  CONTAINER_CLASSES = "mx-auto flex w-full max-w-sm flex-1 flex-col justify-center py-12"
  TITLE_CLASSES = "mb-6 text-center text-lg font-semibold tracking-tight"

  def view_template
    div(class: CONTAINER_CLASSES) do
      Layout::Logo(class: "mb-2 size-20 self-center")
      h1(class: TITLE_CLASSES) { t(".title") }
      render_form
      render_back_button
      render_version_link
    end
  end

  private

  def render_form
    div(class: "rounded-corner p-5") do
      Ui::Form(path: passwords_path, data: { turbo_frame: "_top" }) do |form|
        form.email_field :email_address, label: t(".email_label"),
                                         required: true,
                                         autofocus: true,
                                         autocomplete: "username"

        form.actions do
          form.submit t(".submit"), class: "w-full"
        end
      end
    end
  end

  def render_back_button
    Ui::Button(title: t(".back"), href: new_session_path, variant: :plain, class: "mt-4 self-center")
  end

  def render_version_link
    Layout::VersionLink(class: "mt-6 self-center")
  end
end
