class Block < ApplicationRecord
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

end
