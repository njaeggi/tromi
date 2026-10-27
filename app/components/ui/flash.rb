# frozen_string_literal: true

class Components::Ui::Flash < Components::Base
  CONTAINER_CLASSES = "pointer-events-none fixed inset-x-4 top-16 z-50 flex flex-col items-end gap-2"
  TOAST_CLASSES = "pointer-events-auto flex w-full max-w-sm items-start gap-3 rounded-xl border px-4 py-3 " \
                  "text-sm font-medium shadow-lg transition-opacity duration-300 motion-safe:animate-toast-in " \
                  "data-dismissed:opacity-0"
  ALERT_CLASSES = "#{TOAST_CLASSES} border-red-300 bg-red-100 text-red-800".freeze
  NOTICE_CLASSES = "#{TOAST_CLASSES} border-green-300 bg-green-100 text-green-800".freeze
  DISMISS_CLASSES = "shrink-0 rounded-md opacity-60 transition-opacity hover:opacity-100"

  TOAST_DELAY = 6_000

  def initialize(alert: nil, notice: nil)
    @alert = alert
    @notice = notice
  end

  def view_template
    return unless @alert || @notice

    div(class: CONTAINER_CLASSES) do
      render_toast(@alert, classes: ALERT_CLASSES, role: "alert", delay: TOAST_DELAY)
      render_toast(@notice, classes: NOTICE_CLASSES, role: "status", delay: TOAST_DELAY)
    end
  end

  private

  def render_toast(message, classes:, role:, delay:)
    return unless message

    div(class: classes, role:, data: { controller: "toast", toast_delay_value: delay }) do
      p(class: "flex-1") { message }

      button(type: "button", class: DISMISS_CLASSES, data: { action: "toast#dismiss" }) do
        render PhlexIcons::Icon.new("x", class: "size-4")
      end
    end
  end
end
