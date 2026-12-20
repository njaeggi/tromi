# frozen_string_literal: true

class Views::Users::New < Views::Base
  def initialize(user:)
    @user = user
  end

  def view_template
    Ui::PageHeader(title: t(".title"), back_path: users_path, back_title: t("layout.menu.users"))

    Users::Form(
      user: @user,
      path: users_path,
      cancel_path: users_path
    )
  end
end
