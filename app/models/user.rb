class User < ApplicationRecord
  has_many :unit_residents
  has_many :units, through: :unit_residents

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  enum role: { admin: 0, colaborador: 1, morador: 2 }

  def assign_unit(unit)
    return false unless morador?
    unit_residents.create(unit: unit)
  end
  
  def unassign_unit(unit)
    return false unless morador?
    unit_residents.find_by(unit: unit).destroy
  end

end
