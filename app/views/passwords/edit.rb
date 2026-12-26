# frozen_string_literal: true

class Views::Passwords::Edit < Views::Base
  CONTAINER_CLASSES = "mx-auto flex w-full max-w-sm flex-1 flex-col justify-center py-12"
  TITLE_CLASSES = "mb-6 text-center text-lg font-semibold tracking-tight"

  def initialize(token:)
    @token = token
  end

  def view_template
    div(class: CONTAINER_CLASSES) do
      Layout::Logo(class: "mb-2 size-20 self-center")
      h1(class: TITLE_CLASSES) { t(".title") }
      render_form
      render_version_link
    end
  end

  private

  def render_form
    div(class: "rounded-corner p-5") do
      Ui::Form(path: password_path(@token), method: :put, data: { turbo_frame: "_top" }) do |form|
        form.password_field :password, label: t(".password_label"),
                                       hint: t(".password_hint"),
                                       required: true,
                                       autofocus: true,
                                       autocomplete: "new-password",
                                       maxlength: 72

        form.password_field :password_confirmation, label: t(".password_confirmation_label"),
                                                    required: true,
                                                    autocomplete: "new-password",
                                                    maxlength: 72

        form.actions do
          form.submit t(".submit"), class: "w-full"
        end
      end
    end
  end

  def render_version_link
    Layout::VersionLink(class: "mt-6 self-center")
  end
end
