# frozen_string_literal: true

class Components::Products::CareLabelDialog < Components::Base
  ID = "care-label-dialog"

  def view_template
    Ui::Dialog(id: ID, title: t(".title"))
  end
end
