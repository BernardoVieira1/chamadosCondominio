class CreateTicketTypes < ActiveRecord::Migration[7.2]
  def change
    create_table :ticket_types do |t|
      t.string :name
      t.integer :max_limit

      t.timestamps
    end
  end
end
