# frozen_string_literal: true

# Filters and search inside Ui::Table only request the table frame,
# so the rest of the page does not need to be rendered.
module TableRendering
  private

  def render_page_or_table(page, table)
    render(turbo_frame_request_id == Components::Ui::Table::FRAME_ID ? table : page)
  end
end
