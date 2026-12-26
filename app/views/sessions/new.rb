# frozen_string_literal: true

class Views::Sessions::New < Views::Base
  def initialize(email_address: nil)
    @email_address = email_address
  end

  def view_template
    div(class: "mx-auto flex w-full max-w-sm flex-1 flex-col justify-center py-12") do
      Layout::Logo(class: "mb-2 size-20 self-center")
      h1(class: "mb-6 text-center text-lg font-semibold tracking-tight") { t(".title") }
      render_form
      render_forgot_password_button
      render_version_link
    end
  end

  private

  # Turbo frame requests with an expired session get redirected here.
  #
  # Forcing a reload makes turbo break out of the frame instead of
  # rendering the login inside the app.
  def render_layout? = true

  def layout_options = { requires_reload: turbo_frame_request? }

  def render_form
    div(class: "rounded-corner p-5") do
      Ui::Form(path: session_path, data: { turbo_frame: "_top" }) do |form|
        form.email_field :email_address, label: t(".email_label"),
                                         value: @email_address,
                                         required: true,
                                         autofocus: true,
                                         autocomplete: "username"

        form.password_field :password, label: t(".password_label"),
                                       required: true,
                                       autocomplete: "current-password",
                                       maxlength: 72

        form.checkbox_field :remember_me, label: t(".remember_me")

        form.actions do
          form.submit t(".submit"), class: "w-full"
        end
      end
    end
  end

  def render_forgot_password_button
    Ui::Button(title: t(".forgot_password"), href: new_password_path, variant: :plain, class: "mt-4 self-center")
  end

  def render_version_link
    Layout::VersionLink(class: "mt-6 self-center")
  end
end
