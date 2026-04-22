class CreateMerchantSteps < ActiveRecord::Migration[8.1]
  def change
    create_table :merchant_steps do |t|
      t.references :merchant, null: false, foreign_key: true
      t.references :activation_step, null: false, foreign_key: true
      t.string :status, default: "pending", null: false
      t.boolean :stuck, default: false, null: false
      t.string :stuck_note
      t.datetime :completed_at

      t.timestamps
    end
  end
end
