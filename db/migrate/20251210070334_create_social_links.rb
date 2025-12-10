class CreateSocialLinks < ActiveRecord::Migration[7.0]
  def change
    create_table :social_links do |t|
      t.string :platform
      t.string :url
      t.string :label
      t.string :icon_name
      t.integer :display_order

      t.timestamps
    end
  end
end
