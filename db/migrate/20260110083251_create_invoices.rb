class CreateInvoices < ActiveRecord::Migration[8.1]
  def change
    create_table :invoices do |t|
      t.string :invoice_id
      t.datetime :date_due
      t.string :currency
      t.text :description
      t.integer :seller_address_id
      t.integer :recipient_address_id
      t.string :terms
      t.boolean :status_sent
      t.boolean :status_payed

      t.timestamps
    end
  end
end
