# frozen_string_literal: true

class Views::Mailers::Template < Phlex::HTML
  STYLES = {
    body: {
      margin: 0,
      padding: "32px 16px",
      background_color: "#f4f4f6",
      color: "#141416",
      font_family: "system-ui, Arial, sans-serif",
      font_size: "15px",
      line_height: 1.5
    },
    container: {
      max_width: "480px",
      margin: "0 auto"
    },
    header: {
      margin: "0 0 16px",
      font_size: "18px",
      font_weight: 700,
      letter_spacing: "-0.025em"
    },
    card: {
      padding: "24px",
      background_color: "#ffffff",
      border: "1px solid #d4d4da",
      border_radius: "16px"
    },
    title: {
      margin: "0 0 16px",
      font_size: "18px",
      font_weight: 600
    },
    actions: {
      margin: "24px 0 0"
    },
    action: {
      display: "inline-block",
      padding: "10px 16px",
      background_color: "#6b1426",
      color: "#ffffff",
      border_radius: "8px",
      font_weight: 600,
      text_decoration: "none"
    }
  }.freeze

  def initialize(title:, body:, action: nil)
    @title = title
    @body = body
    @action = action
  end

  def view_template
    doctype

    html(lang: I18n.locale) do
      head do
        meta(charset: "utf-8")
        meta(name: "viewport", content: "width=device-width,initial-scale=1")
      end

      body(style: STYLES[:body]) do
        div(style: STYLES[:container]) do
          p(style: STYLES[:header]) { "Tromi" }
          div(style: STYLES[:card]) { render_content }
        end
      end
    end
  end

  private

  def render_content
    h1(style: STYLES[:title]) { @title }

    @body.each do |line|
      p { line }
    end

    render_action if @action
  end

  def render_action
    p(style: STYLES[:actions]) do
      a(href: @action[:url], style: STYLES[:action]) { @action[:label] }
    end
  end
end
