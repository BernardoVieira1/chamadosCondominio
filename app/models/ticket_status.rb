class TicketStatus < ApplicationRecord
  validate :only_one_default
  validate :only_one_final
  validate :not_both_default_and_final
  validates :name, presence: true

  private

  def only_one_default
    if is_default? && TicketStatus.where(is_default: true).where.not(id: id).exists?
      errors.add(:is_default, "já existe um status padrão")
    end
  end

  def only_one_final
    if is_final? && TicketStatus.where(is_final: true).where.not(id: id).exists?
      errors.add(:is_final, "já existe um status final")
    end
  end

  def not_both_default_and_final
    if is_default? && is_final?
      errors.add(:base, "um status não pode ser padrão e final ao mesmo tempo")
    end
  end
end
