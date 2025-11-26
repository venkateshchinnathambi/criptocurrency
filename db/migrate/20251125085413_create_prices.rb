class CreatePrices < ActiveRecord::Migration[8.0]
  def change
    create_table :prices do |t|
      t.string :symbol
      t.string :string
      t.string :price
      t.string :decimal

      t.timestamps
    end
  end
end
