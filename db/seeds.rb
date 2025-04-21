# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Clear any existing data
User.destroy_all
Category.destroy_all
Product.destroy_all
Order.destroy_all
OrderItem.destroy_all

# Create Users
user1 = User.create(name: "John Doe", email: "john.doe@example.com")
user2 = User.create(name: "Jane Smith", email: "jane.smith@example.com")

# Create Categories
electronics = Category.create(name: "Electronics")
clothing = Category.create(name: "Clothing")

# Create Products
product1 = Product.create(name: "Laptop", price: 1500.0, category: electronics)
product2 = Product.create(name: "Smartphone", price: 800.0, category: electronics)
product3 = Product.create(name: "T-Shirt", price: 20.0, category: clothing)

# Create Orders
order1 = Order.create(user: user1, total_price: 0)  # total_price will be calculated later
order2 = Order.create(user: user2, total_price: 0)

# Add Order Items
OrderItem.create(order: order1, product: product1, quantity: 1)
OrderItem.create(order: order1, product: product2, quantity: 2)
OrderItem.create(order: order2, product: product3, quantity: 3)

# Calculate Total Prices for Orders
order1.calculate_total_price
order2.calculate_total_price

# Output for verification
puts "Order 1 total price: #{order1.total_price}"
puts "Order 2 total price: #{order2.total_price}"
