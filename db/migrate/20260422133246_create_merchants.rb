class CreateMerchants < ActiveRecord::Migration[8.1]
  def change
    create_table :merchants do |t|
      t.string :name
      t.string :email
      t.string :business_name
      t.string :token
      t.datetime :onboarded_at

      t.timestamps
    end
    add_index :merchants, :token, unique: true
  end
end
