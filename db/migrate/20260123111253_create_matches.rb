class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.datetime :scheduled_at
      # t.integer :status
      t.bigint :winner_id

      t.timestamps
    end
  end
end
