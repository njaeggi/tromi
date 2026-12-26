# frozen_string_literal: true

class SessionsController < ApplicationController
  allow_unauthenticated_access only: [:new, :create]

  before_action :redirect_to_root, only: :new, if: :authenticated?
  rate_limit to: 5, within: 3.minutes, only: :create, with: lambda {
    redirect_to new_session_path, alert: t("global.flash.rate_limited")
  }

  def new
    render Views::Sessions::New.new(email_address: params[:email_address])
  end

  def create
    if (user = User.active.authenticate_by(params.permit(:email_address, :password)))
      start_new_session_for user, remember: remember_user?
      redirect_to after_authentication_url
    else
      redirect_to new_session_path, alert: t(".invalid_credentials")
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_path, status: :see_other
  end

  private

  def redirect_to_root = redirect_to root_path

  def remember_user? = ActiveModel::Type::Boolean.new.cast(params[:remember_me])
end
