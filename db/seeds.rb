# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)
# db/seeds.rb
Article.create(title: "First Post", body: "This is the body of the first post.")
Article.create(title: "Second Post", body: "Another post for testing.")
# db/seeds.rb
tag1 = Tag.create(name: "Rails")
tag2 = Tag.create(name: "OOP")
article = Article.create(title: "Learning Rails", body: "Rails is awesome!")
article.tags << [tag1, tag2]

10.times do |i|
    Project.create(name: "Project#{i+1}", description: "Des#{i+1}")
end

