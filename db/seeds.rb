# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

User.find_or_create_by!(email: 'admin@gmail.com') do |user|
  user.name = "admin"
  user.phone = "84988887777"
  user.password = '123456'
  user.password_confirmation = '123456'
  user.role = :admin
end

statuses = [
  { name: "Não Iniciado", is_default: true, is_final: false },
  { name: "Em Andamento", is_default: false, is_final: false },
  { name: "Concluído",    is_default: false, is_final: true },
  { name: "Atrasado",     is_default: false, is_final: false }
]

statuses.each do |attrs|
  TicketStatus.find_or_create_by!(name: attrs[:name]) do |status|
    status.is_default = attrs[:is_default]
    status.is_final = attrs[:is_final]
  end
end
