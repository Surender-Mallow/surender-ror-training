class AddKeywordsToJobs < ActiveRecord::Migration[8.0]
  disable_ddl_transaction!

  def change
    add_column :jobs, :keywords, :jsonb, default: []
    add_index :jobs, :keywords, using: :gin, algorithm: :concurrently
  end
end
