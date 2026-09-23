class MaterialsController < ApplicationController
  def index
    render Views::Materials::Index.new
  end
end
