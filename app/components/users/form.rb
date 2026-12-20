# frozen_string_literal: true

class Components::Users::Form < Components::Base
  def initialize(user:, path:, cancel_path:)
    @user = user
    @path = path
    @cancel_path = cancel_path
  end

  def view_template
    Ui::Form(model: @user, path: @path) do |form|
      render_details(form)

      form.actions do
        form.submit t("global.save")
        form.cancel t("global.cancel"), @cancel_path
      end
    end
  end

  private

  def render_details(form)
    form.group(t(".details.title")) do
      form.row do
        form.text_field :first_name
        form.text_field :last_name
      end

      form.email_field :email_address
    end
  end
end
