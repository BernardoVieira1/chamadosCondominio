class UnitResident < ApplicationRecord
  belongs_to :user
  belongs_to :unit
end
