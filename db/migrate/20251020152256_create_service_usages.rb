class CreateServiceUsages < ActiveRecord::Migration[8.0]
  def change
    create_table :service_usages do |t|
      t.references :reservation, null: false, foreign_key: true
      t.references :service, null: false, foreign_key: true
      t.integer :quantity
      t.datetime :used_at
      t.string :note

      t.timestamps
    end
  end
end
