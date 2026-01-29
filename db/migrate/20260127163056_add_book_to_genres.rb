class AddBookToGenres < ActiveRecord::Migration[8.1]
  def change
    add_reference :genres, :book, null: false, foreign_key: true
  end
end
