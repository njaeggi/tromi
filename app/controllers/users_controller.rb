# frozen_string_literal: true

class UsersController < ApplicationController
  def index
    render Views::Users::Index.new(users:)
  end

  def new
    render Views::Users::New.new(user:)
  end

  def edit
    render Views::Users::Edit.new(user:)
  end

  def create
    user.attributes = user_params
    # Placeholder until users set their own password
    user.password = SecureRandom.base58(32)

    if user.save
      redirect_to users_path, notice: record_notice(user, :created)
    else
      render Views::Users::New.new(user:), status: :unprocessable_content
    end
  end

  def update
    if user.update(user_params)
      redirect_to users_path, notice: record_notice(user, :updated)
    else
      render Views::Users::Edit.new(user:), status: :unprocessable_content
    end
  end

  private

  def user_params
    params.expect(user: [:first_name, :last_name, :email_address])
  end

  def user = @user ||= params[:id] ? User.find(params.expect(:id)) : User.new

  def users = @users ||= User.order(:last_name, :first_name)
end
