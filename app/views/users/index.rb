# frozen_string_literal: true

class Views::Users::Index < Views::Base
  def initialize(users:)
    @users = users
  end

  def view_template
    Ui::PageHeader(title: t(".title")) do
      Ui::Button(href: new_user_path, title: t(".add_user"), icon: "plus")
    end

    Users::Table(users: @users)
  end
end
