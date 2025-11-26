class RemoveColumnToPrices < ActiveRecord::Migration[8.0]
  def change
    remove_column :prices, :string, :string 
    remove_column :prices, :decimal, :string
    
  end
end
