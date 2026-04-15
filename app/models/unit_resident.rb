class UnitResident < ApplicationRecord
  belongs_to :user
  belongs_to :unit

  validates :unit_id, uniqueness: { scope: :user_id, message: "já está vinculada a este morador" }

end
