class BooksController < ApplicationController
  include Pagy::Backend
  def index
    @pagy, @books = pagy(Book.all)
  end
end
