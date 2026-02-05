class BooksController < ApplicationController
  include Pagy::Backend

  def index
    @pagy, @books = pagy(Book.all)
    @activities = PublicActivity::Activity.order(created_at: :desc)
  end

  def new
    @book = Book.new
  end

  def create
  @book = current_user.books.build(book_params)
    if @book.save
      flash[:notice] = "Book was successfully created"
      redirect_to books_path
    else
      flash.now[:alert] = "Book error!"
      render :new
    end
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params)
      redirect_to books_path, notice: "Book was successfully updated."
    else
      render :edit
    end
  end

  private

  def book_params
    params.require(:book).permit(:name, :short_description, :cover)
  end
end
