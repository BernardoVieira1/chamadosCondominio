class AddDefaultAndFinalToTicketStatuses < ActiveRecord::Migration[7.2]
  def change
    add_column :ticket_statuses, :is_default, :boolean, default: false
    add_column :ticket_statuses, :is_final, :boolean, default: false
  end
end
