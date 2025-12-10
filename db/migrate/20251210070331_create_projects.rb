class CreateProjects < ActiveRecord::Migration[7.0]
  def change
    create_table :projects do |t|
      t.string :name
      t.text :description
      t.string :link_url
      t.string :link_label
      t.integer :display_order

      t.timestamps
    end
  end
end
