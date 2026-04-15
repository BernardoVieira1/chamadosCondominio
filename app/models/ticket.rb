class Ticket < ApplicationRecord
  has_many :comments, dependent: :destroy
  belongs_to :ticket_status
  belongs_to :unit
  belongs_to :user
  belongs_to :ticket_type
  belongs_to :closed_by, class_name: "User", optional: true
  has_many_attached :attachments
  validate :attachment_content_type
  validates :description, presence: true

  def attachment_content_type
    attachments.each do |attachment|
      unless attachment.content_type.start_with?("image/", "video/")
        errors.add(:attachments, "apenas imagens e vídeos!")
      end
    end
  end
end
