# frozen_string_literal: true

class Views::Sessions::New < Views::Base
  register_value_helper :turbo_page_requires_reload

  def initialize(email_address: nil)
    @email_address = email_address
  end

  def view_template
    # Turbo frame requests with an expired session get redirected here. 
    # 
    # Forcing a reload makes turbo break out of the frame instead of
    # rendering the login inside the app.
    turbo_page_requires_reload

    div(class: "mx-auto w-full max-w-sm pt-24") do
      h1(class: "text-xl font-semibold tracking-tight sm:text-2xl") { t(".title") }

      render_form
    end
  end

  private

  def render_form
    render Components::Ui::Form.new(path: session_path, class: "mt-8", data: { turbo_frame: "_top" }) do |form|
      form.email_field :email_address, label: t(".email_label"),
                                       value: @email_address,
                                       required: true,
                                       autofocus: true,
                                       autocomplete: "username"

      form.password_field :password, label: t(".password_label"),
                                     required: true,
                                     autocomplete: "current-password",
                                     maxlength: 72

      form.actions do
        form.submit t(".submit"), class: "w-full"
      end
    end
  end
end
