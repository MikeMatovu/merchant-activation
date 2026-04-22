class CreateActivationSteps < ActiveRecord::Migration[8.1]
  def change
    create_table :activation_steps do |t|
      t.string :title
      t.text :description
      t.integer :position
      t.boolean :required

      t.timestamps
    end
  end
end
