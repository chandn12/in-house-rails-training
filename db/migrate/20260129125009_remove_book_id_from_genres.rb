class RemoveBookIdFromGenres < ActiveRecord::Migration[8.1]
  def change
    remove_reference :genres, :book, null: false, foreign_key: true
  end
end
