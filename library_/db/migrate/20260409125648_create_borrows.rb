class CreateBorrows < ActiveRecord::Migration[8.1]
  def change
    create_table :borrows do |t|
      t.references :book, null: false, foreign_key: true
      t.references :member, null: false, foreign_key: true
      t.date :issued_on
      t.date :return_date

      t.timestamps
    end
  end
end
