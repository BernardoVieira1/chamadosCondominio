class Unit < ApplicationRecord
  belongs_to :block
  has_many :unit_residents
  has_many :tickets
  has_many :users, through: :unit_residents
end
