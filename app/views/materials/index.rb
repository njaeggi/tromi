# frozen_string_literal: true

class Views::Materials::Index < Views::Base
  def view_template
    h1 { "Materials" }
  end
end
