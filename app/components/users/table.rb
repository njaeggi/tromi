# frozen_string_literal: true

class Components::Users::Table < Components::Base
  def initialize(users:)
    @users = users
  end

  def view_template
    Ui::Table(@users) do |table|
      table.column(t(".name")) { it.to_s }
      table.column(t(".email_address")) { it.email_address }
      table.column(t(".status")) { it.active? ? t(".active") : t(".deactivated") }
      table.column(t(".last_sign_in_at")) { last_sign_in_label(it) }

      table.actions { render_actions(it) }
    end
  end

  private

  def render_actions(user)
    Ui::Button(href: edit_user_path(user), icon: "pencil", variant: :plain)
    Ui::Dropdown(icon: "ellipsis", variant: :plain, chevron: false) do |menu|
      if user.active?
        menu.button_item(t(".deactivate"), user_activation_path(user), method: :delete, icon: "user-x")
      else
        menu.button_item(t(".activate"), user_activation_path(user), icon: "user-check")
      end
    end
  end

  def last_sign_in_label(user)
    user.last_sign_in_at ? l(user.last_sign_in_at, format: :short) : t(".never")
  end
end
