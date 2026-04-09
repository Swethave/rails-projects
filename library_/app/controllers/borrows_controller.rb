class BorrowsController < ApplicationController
  before_action :set_book
  before_action :set_borrow, only: %i[show edit update destroy]

  def index
    @borrows = @book.borrows
  end

  def show
  end

  def new
    @borrow = @book.borrows.new
  end

  def create
    @borrow = @book.borrows.new(borrow_params)

    if @borrow.save
      redirect_to books_path
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @borrow.update(borrow_params)
      redirect_to books_path
    else
      render :edit
    end
  end

  def destroy
    @borrow.destroy
    redirect_to books_path
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def set_borrow
    @borrow = @book.borrows.find(params[:id])
  end

  def borrow_params
    params.require(:borrow).permit(:member_id, :issued_on, :return_date)
  end
end