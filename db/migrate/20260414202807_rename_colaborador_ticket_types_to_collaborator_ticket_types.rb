class RenameColaboradorTicketTypesToCollaboratorTicketTypes < ActiveRecord::Migration[7.2]
  def change
    rename_table :colaborador_ticket_types, :collaborator_ticket_types
  end
end
