# frozen_string_literal: true

module DragAndDropHelper
  def dispatch_file_drag_event(element, name, filename: "logo.png", content_type: "image/png")
    execute_script(<<~JS, element, name, filename, content_type)
      const [element, name, filename, type] = arguments
      const dataTransfer = new DataTransfer()
      dataTransfer.items.add(new File([""], filename, { type }))
      element.dispatchEvent(new DragEvent(name, { dataTransfer, bubbles: true, cancelable: true }))
    JS
  end
end

RSpec.configure do |config|
  config.include DragAndDropHelper, type: :system
end
