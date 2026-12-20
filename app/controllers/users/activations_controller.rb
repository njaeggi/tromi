# frozen_string_literal: true

class Users::ActivationsController < ApplicationController
  def create
    user.activate!
    redirect_to_users
  end

  def destroy
    user.deactivate!
    redirect_to_users
  end

  private

  def user = @user ||= User.find(params.expect(:user_id))

  def redirect_to_users = redirect_to users_path, notice: t(".notice", user: user.to_s), status: :see_other
end
