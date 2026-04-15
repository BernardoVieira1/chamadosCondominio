class User < ApplicationRecord
  has_many :unit_residents
  has_many :units, through: :unit_residents

  has_many :collaborator_ticket_types
  has_many :ticket_types, through: :collaborator_ticket_types

  has_many :tickets, through: :units

  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

  validates :name, :phone, presence: true

  enum role: { admin: 0, colaborador: 1, morador: 2 }

  def assign_ticket_type(ticket_type)
    return false unless colaborador?
    collaborator_ticket_types.create(ticket_type: ticket_type)
  end

  def unassign_ticket_type(ticket_type)
    return false unless colaborador?
    collaborator_ticket_types.find_by(ticket_type: ticket_type).destroy
  end

  def assign_unit(unit)
    return false unless morador?
    unit_residents.create(unit: unit)
  end

  def unassign_unit(unit)
    return false unless morador?
    unit_residents.find_by(unit: unit).destroy
  end
end
