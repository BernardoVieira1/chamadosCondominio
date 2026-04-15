class Block < ApplicationRecord
  has_many :units
  validates :name, presence: true
  validates :floors, :units_per_floor, numericality: { only_integer: true, greater_than: 0  }
  validate :blcock_edit_disabled


  after_create do
    units = []

    (1..self.floors).each do |floor|
      (1..self.units_per_floor).each do |unit_number|
        identifier = "#{self.id}-#{floor}%02d" % unit_number

        units.push({ identifier: identifier, floor: floor, block_id: self.id })
      end
    end

    Unit.insert_all(units)
  end

  def blcock_edit_disabled
    if units.exists? && (floors_changed? || units_per_floor_changed?)
      errors.add(:base, "Não é possível alterar a estrutura com unidades já criadas")
    end
  end
end
