class TicketType < ApplicationRecord
  has_many :collaborator_ticket_types
  has_many :users, through: :collaborator_ticket_types

  validates :name, presence: true
  validates :max_limit, numericality: { only_integer: true, greater_than: 0 }
end
