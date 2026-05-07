# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

company = Company.find_or_create_by!(domain: "acme.example") do |record|
  record.name = "Acme Inc"
  record.legal_name = "Acme Incorporated"
  record.active = true
end

company.employees.find_or_create_by!(email: "alex@acme.example") do |employee|
  employee.first_name = "Alex"
  employee.last_name = "Rivera"
  employee.title = "Engineer"
  employee.department = "Product"
  employee.hired_on = Date.current
  employee.status = "active"
end
