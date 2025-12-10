class CreatePageContents < ActiveRecord::Migration[7.0]
  def change
    create_table :page_contents do |t|
      t.string :key
      t.text :content
      t.string :page

      t.timestamps
    end
  end
end
