class BooksController < ApplicationController
  def index
    @books = Book.sample_titles
  end
end
