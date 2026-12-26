# frozen_string_literal: true

class ApplicationMailer < ActionMailer::Base
  private

  def compose_mail(user:, **content)
    mail(to: user.email_address) do |format|
      format.html { render mail_template(user:, **content) }
    end
  end

  def mail_template(user:, body:, **content)
    Views::Mailers::Template.new(
      title: default_i18n_subject,
      body: [
        t("application_mailer.salutation", name: user.first_name),
        *body
      ],
      **content
    )
  end
end
