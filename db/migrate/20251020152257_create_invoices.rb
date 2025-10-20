class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.references :reservation, null: false, foreign_key: true
      t.integer :nights_subtotal
      t.integer :services_subtotal
      t.integer :tax
      t.integer :total
      t.datetime :issued_at
      t.integer :status, default: 0

      t.timestamps
    end
  end
end
