class Ticket < ApplicationRecord
  has_many :comments
  belongs_to :ticket_status
  belongs_to :unit
  belongs_to :user
  belongs_to :ticket_type
  belongs_to :closed_by, class_name: "User", optional: true
  has_many_attached :attachments
end
