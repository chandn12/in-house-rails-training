class GenresController < ApplicationController
  include Pagy::Backend
  def index
    @pagy, @genres = pagy(Genre.all)
  end
end
