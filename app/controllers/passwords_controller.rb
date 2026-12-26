# frozen_string_literal: true

class PasswordsController < ApplicationController
  allow_unauthenticated_access

  before_action :set_user_by_token, only: [:edit, :update]

  rate_limit to: 5, within: 3.minutes, only: :create, with: lambda {
    redirect_to new_password_path, alert: t("global.flash.rate_limited")
  }

  def new
    render Views::Passwords::New.new
  end

  def edit
    render Views::Passwords::Edit.new(token: params[:token])
  end

  def create
    user = User.active.find_by(email_address: params[:email_address])
    UserMailer.password_reset(user).deliver_later if user

    redirect_to new_session_path, notice: t(".notice")
  end

  def update
    if @user.update(password_params)
      @user.sessions.destroy_all
      redirect_to new_session_path, notice: t(".notice")
    else
      redirect_to edit_password_path(params[:token]), alert: @user.errors.full_messages.to_sentence
    end
  end

  private

  def set_user_by_token
    @user = User.active.find_by_token_for!(:password_reset, params[:token])
  rescue ActiveSupport::MessageVerifier::InvalidSignature, ActiveRecord::RecordNotFound
    redirect_to new_password_path, alert: t("passwords.invalid_token")
  end

  def password_params
    permitted = params.permit(:password, :password_confirmation)
    permitted.merge(password: permitted[:password].presence)
  end
end
