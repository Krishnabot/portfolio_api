class CreateWorkExperiences < ActiveRecord::Migration[7.0]
  def change
    create_table :work_experiences do |t|
      t.string :company
      t.string :role
      t.string :start_date
      t.string :end_date
      t.boolean :current

      t.timestamps
    end
  end
end
