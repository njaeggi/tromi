# frozen_string_literal: true

class CollectionsController < ApplicationController
  def index
    render Views::Collections::Index.new(collections:)
  end

  def show
    render Views::Collections::Show.new(collection:, products:)
  end

  def new
    render Views::Collections::New.new(collection:)
  end

  def edit
    render Views::Collections::Edit.new(collection:)
  end

  def create
    collection.attributes = collection_params

    if collection.save
      redirect_to collection_path(collection), notice: record_notice(collection, :created)
    else
      render Views::Collections::New.new(collection:), status: :unprocessable_content
    end
  end

  def update
    if collection.update(collection_params)
      redirect_to collection_path(collection), notice: record_notice(collection, :updated)
    else
      render Views::Collections::Edit.new(collection:), status: :unprocessable_content
    end
  end

  def destroy
    if collection.destroy
      redirect_to collections_path, notice: record_notice(collection, :deleted), status: :see_other
    else
      redirect_to collection_path(collection), alert: collection.errors.full_messages.to_sentence, status: :see_other
    end
  end

  private

  def collection_params
    params.expect(collection: [:name, :code, :edition])
  end

  def collection = @collection ||= params[:id] ? Collection.find(params.expect(:id)) : Collection.new

  def collections = @collections ||= Collection.order(:name, :edition)

  def products = @products ||= collection.products.includes(bill_of_materials: :material).order(:name)
end
