class Ticket < ApplicationRecord
  belongs_to :ticket_status
  belongs_to :unit
  belongs_to :user
  belongs_to :ticket_type
  belongs_to :closed_by, class_name: "User", optional: true
end
