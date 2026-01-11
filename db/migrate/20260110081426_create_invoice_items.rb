class CreateInvoiceItems < ActiveRecord::Migration[8.1]
  def change
    create_table :invoice_items do |t|
      t.integer :order_no
      t.string :item_id
      t.string :item_description_short
      t.text :item_description
      t.string :unit
      t.decimal :unit_price
      t.decimal :vat_rate
      t.integer :item_count

      t.timestamps
    end
  end
end
