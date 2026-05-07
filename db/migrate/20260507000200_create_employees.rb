class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    create_table :employees do |t|
      t.references :company, null: false, foreign_key: true
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :title
      t.string :department
      t.date :hired_on
      t.string :status, null: false, default: "active"

      t.timestamps
    end

    add_index :employees, [ :company_id, :email ], unique: true
    add_index :employees, [ :company_id, :status ]
    add_index :employees, [ :company_id, :department ]
  end
end
