class CreateAddresses < ActiveRecord::Migration[8.1]
  def change
    create_table :addresses do |t|
      t.string :name
      t.string :street
      t.string :postal_code
      t.string :city
      t.string :country_code

      t.timestamps
    end
  end
end
