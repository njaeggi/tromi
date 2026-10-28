# frozen_string_literal: true

class Components::Ui::NameWithSku < Components::Base
  def initialize(record)
    @record = record
  end

  def view_template
    div { @record.name }
    div(class: "mt-0.5 text-xs text-muted") { @record.sku }
  end
end
