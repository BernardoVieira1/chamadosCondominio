class CreateUnits < ActiveRecord::Migration[7.2]
  def change
    create_table :units do |t|
      t.string :identifier
      t.integer :floor
      t.references :block, null: false, foreign_key: true

      t.timestamps
    end
  end
end
