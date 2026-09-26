# frozen_string_literal: true

class Views::Sessions::New < Views::Base
  def initialize(email_address: nil, alert: nil, notice: nil)
    @email_address = email_address
    @alert = alert
    @notice = notice
  end

  def view_template
    div(class: "mx-auto w-full max-w-sm pt-24") do
      h1(class: "text-2xl font-semibold tracking-tight") { t(".title") }

      render_flash
      render_form
    end
  end

  private

  def render_flash
    div(class: "mt-6 rounded-lg bg-red-50 px-3 py-2 text-sm text-red-700") { @alert } if @alert
    div(class: "mt-6 rounded-lg bg-green-50 px-3 py-2 text-sm text-green-700") { @notice } if @notice
  end

  def render_form
    render Components::Ui::BasicForm.new(path: session_path, class: "mt-8", data: { turbo_frame: "_top" }) do |form|
      form.fields do
        form.email_field :email_address, label: t(".email_label"),
                                         value: @email_address,
                                         required: true,
                                         autofocus: true,
                                         autocomplete: "username"

        form.password_field :password, label: t(".password_label"),
                                       required: true,
                                       autocomplete: "current-password",
                                       maxlength: 72
      end

      form.actions do
        form.submit t(".submit"), class: "w-full"
      end
    end
  end
end
