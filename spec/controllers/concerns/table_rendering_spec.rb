# frozen_string_literal: true

require "rails_helper"

RSpec.describe TableRendering, type: :controller do
  render_views

  controller(ApplicationController) do
    include TableRendering

    allow_unauthenticated_access

    def index
      render_page_or_table TestPage.new, TestTable.new
    end
  end

  before do
    stub_const("TestPage", Class.new(Phlex::HTML) { def view_template = plain("page") })
    stub_const("TestTable", Class.new(Phlex::HTML) { def view_template = plain("table") })
  end

  describe "#render_page_or_table" do
    it "renders page" do
      get :index

      expect(response.body).to eq("page")
    end

    it "renders table for table frame request" do
      request.headers["Turbo-Frame"] = "table_frame"

      get :index

      expect(response.body).to eq("table")
    end

    it "renders page for other frame request" do
      request.headers["Turbo-Frame"] = "main_content"

      get :index

      expect(response.body).to eq("page")
    end
  end
end
