# frozen_string_literal: true

class UsersController < ApplicationController
  def index
    render Views::Users::Index.new(users:)
  end

  private

  def users = @users ||= User.order(:last_name, :first_name)
end
