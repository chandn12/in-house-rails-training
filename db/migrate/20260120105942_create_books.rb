class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :name
      t.text :short_description

      t.timestamps
    end
  end
end
