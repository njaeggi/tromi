# frozen_string_literal: true

class Views::Users::Index < Views::Base
  def initialize(users:)
    @users = users
  end

  def view_template
    Ui::PageHeader(title: t(".title"))

    Users::Table(users: @users)
  end
end
