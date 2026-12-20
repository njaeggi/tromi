# frozen_string_literal: true

module Authentication
  extend ActiveSupport::Concern

  included do
    before_action :require_authentication
    helper_method :authenticated?
  end

  class_methods do
    def allow_unauthenticated_access(**)
      skip_before_action(:require_authentication, **)
    end
  end

  private

  def authenticated?
    resume_session
  end

  def require_authentication
    resume_session || request_authentication
  end

  def resume_session
    Current.session ||= find_session_by_cookie
  end

  def find_session_by_cookie
    Session.unexpired.find_by(id: cookies.signed[:session_id]) if cookies.signed[:session_id]
  end

  def request_authentication
    session[:return_to_after_authenticating] = request.url
    redirect_to new_session_path
  end

  def after_authentication_url
    session.delete(:return_to_after_authenticating) || root_url
  end

  # Without remember the cookie is a browser session cookie
  def start_new_session_for(user, remember: false)
    Current.session = user.transaction do
      user.update!(last_sign_in_at: Time.current)
      user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip)
    end

    cookies.signed[:session_id] = {
      value: Current.session.id,
      expires: (Session::LIFETIME.from_now if remember),
      httponly: true,
      same_site: :lax
    }
  end

  def terminate_session
    Current.session.destroy
    cookies.delete(:session_id)
  end
end
