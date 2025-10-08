class AddSkillsetToUsers < ActiveRecord::Migration[8.0]
  disable_ddl_transaction!

  def change
    add_column :users, :skillset, :jsonb, default: []
    add_index :users, :skillset, using: :gin, algorithm: :concurrently
  end
end
