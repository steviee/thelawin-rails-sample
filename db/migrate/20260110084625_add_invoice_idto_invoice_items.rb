class AddInvoiceIdtoInvoiceItems < ActiveRecord::Migration[8.1]
  def change
    add_column :invoice_items, :invoice_id, :integer
  end
end
