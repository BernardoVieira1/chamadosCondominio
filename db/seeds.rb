# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.create!(
  name: "admin",
  phone: "84988887777",
  email: 'admin@gmail.com',
  password: '123456',
  password_confirmation: '123456',
  role: :admin
)

TicketStatus.create!([
  { name: "Não Iniciado", is_default: true },
  { name: "Em Andamento" },
  { name: "Concluído", is_final: true },
  { name: "Atrasado" }
])
