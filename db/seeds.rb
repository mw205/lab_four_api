# Clear existing data to start fresh
Post.destroy_all
User.destroy_all

# Create Users
user1 = User.create!(name: "Alice Smith", email: "alice@example.com")
user2 = User.create!(name: "Bob Jones", email: "bob@example.com")

# Create Posts associated with those users
user1.posts.create!(title: "Hello World", body: "This is Alice's first post!")
user1.posts.create!(title: "Ruby on Rails API", body: "Building APIs with Rails is so easy and fast.")
user2.posts.create!(title: "Dockerizing Rails", body: "Docker makes local development reproducible and clean.")

puts "Seed data successfully created!"
puts "Created #{User.count} users."
puts "Created #{Post.count} posts."
