# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

if AdminUser.count == 0
  AdminUser.create!(
    email: "admin@example.com",
    password: "password",
    password_confirmation: "password"
  )
  puts "Created default admin user: admin@example.com / password"
end

# Optional: Add some sample content if you like
if Project.count == 0
  Project.create!(
    name: "Sample Project",
    description: "This is a sample project to demonstrate the API.",
    link_url: "https://example.com",
    link_label: "View Project",
    display_order: 1
  )
  puts "Created sample project"
end
