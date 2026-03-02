class BooksController < ApplicationController
  include Pagy::Backend

  def index
    @books = Book.recent_first
    @pagy, @books = pagy(@books)
    @activities = PublicActivity::Activity.order(created_at: :desc)
  end

  def new
    @book = Book.new
  end

  def show
    @book = Book.find(params[:id])
    can? :show, @book
  end

  def edit
    @book = Book.find(params[:id])
    can? :edit, @book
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
    @book.undiscard
    redirect_to books_path, notice: "Book was successfully restored."

    unless can? :update, @book
      return head :forbidden
    end

    if @book.update(book_params)
      redirect_to books_path, notice: "Book was successfully updated."
    else
      flash.now[:alert] = "Book failed."
      render :edit
    end
  end

  def destroy
    @book = Book.find(params[:id])
    can? :destroy, @book
    @book.discard
    redirect_to books_path, notice: "Book was successfully removed."
  end

  def undiscard
    @book = Book.with_discarded.find(params[:id])
    @book.undiscard
    redirect_to books_path
  end

  private

  def book_params
    params.require(:book).permit(:name, :short_description, :cover, genre_ids: [])
  end
end
