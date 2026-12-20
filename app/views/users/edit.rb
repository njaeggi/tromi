# frozen_string_literal: true

class Views::Users::Edit < Views::Base
  def initialize(user:)
    @user = user
  end

  def view_template
    Ui::PageHeader(title: t(".title", user: @user.to_s), back_path: users_path, back_title: t("layout.menu.users"))

    Users::Form(
      user: @user,
      path: user_path(@user),
      cancel_path: users_path
    )
  end
end
