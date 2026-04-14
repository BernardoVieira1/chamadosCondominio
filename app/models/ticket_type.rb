class TicketType < ApplicationRecord
  has_many :collaborator_ticket_types
  has_many :users, through: :collaborator_ticket_types
end
