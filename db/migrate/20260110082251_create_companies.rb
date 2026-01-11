class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.string :name
      t.integer :address_id
      t.string :email
      t.string :phone
      t.string :vat_id
      t.string :sepa_iban
      t.string :sepa_bic

      t.timestamps
    end
  end
end
