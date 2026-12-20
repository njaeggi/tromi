# frozen_string_literal: true

class Components::Users::Table < Components::Base
  def initialize(users:)
    @users = users
  end

  def view_template
    Ui::Table(@users) do |table|
      table.column(t(".name")) { it.to_s }
      table.column(t(".email_address")) { it.email_address }
    end
  end
end
