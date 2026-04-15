# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
require 'open-uri'

puts "cleaning database"
Article.destroy_all

puts "creating articles"

file1 = URI.open(ENV.fetch("SEED_IMAGE_1_URL", "https://picsum.photos/seed/gallery1/800/600"))
article1 = Article.new(title: "The Gang", body: "Back in the Shadow Industry")
article1.photos.attach(io: file1, filename: "article1.jpg", content_type: "image/jpg")
article1.save

file2 = URI.open(ENV.fetch("SEED_IMAGE_2_URL", "https://picsum.photos/seed/gallery2/800/600"))
article2 = Article.new(title: "Cha Boy", body: "Cha Boy on the Stairwell")
article2.photos.attach(io: file2, filename: "article2.jpg", content_type: "image/jpg")
article2.save

puts "DONE"
