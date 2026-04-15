class CollaboratorTicketType < ApplicationRecord
  belongs_to :user
  belongs_to :ticket_type

  validates :ticket_type_id, uniqueness: { scope: :user_id, message: "já está vinculado a este colaborador" }

end
