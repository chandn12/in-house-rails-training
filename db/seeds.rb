require 'faker'

# Create Users
20.times do
  user = User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    date_of_birth: Faker::Date.birthday(min_age: 18, max_age: 65),
    email: Faker::Internet.unique.email,
    password: Faker::Internet.password(min_length: 8)
  )

  book = Book.create!(
    name: Faker::Book.unique.title,
    short_description: Faker::Lorem.paragraph(sentence_count: 2),
    user: user
  )
end

# Create 10 Genres
10.times do
  genre = Genre.create!(
    name: Faker::Book.unique.genre,
  )
end
