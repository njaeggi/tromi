# frozen_string_literal: true

class UserMailer < ApplicationMailer
  def password_reset(user)
    compose_mail(
      user:,
      body: [
        t(".body"),
        t(".expiry", count: user.password_reset_token_expires_in.in_minutes.to_i)
      ],
      action: {
        label: t(".action"),
        url: edit_password_url(user.password_reset_token)
      }
    )
  end
end
