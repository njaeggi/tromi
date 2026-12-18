# frozen_string_literal: true

module ViewContextHelper
  def view_context
    @view_context ||= begin
      controller = ApplicationController.new
      controller.set_request!(ActionDispatch::TestRequest.create)
      # The content security policy nonce is stored in the session
      controller.request.session = ActionController::TestSession.new
      # Components building urls from the current request need a route
      controller.request.path_parameters = { controller: "materials", action: "index" }
      controller.set_response!(ApplicationController.make_response!(controller.request))
      controller.view_context
    end
  end
end

RSpec.configure do |config|
  config.include ViewContextHelper, file_path: %r{spec/(components|views)/}
end
