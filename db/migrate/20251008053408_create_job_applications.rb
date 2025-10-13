class CreateJobApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :job_applications, id: :uuid do |t|
      t.references :user, type: :uuid, null: false
      t.references :job, type: :uuid, null: false
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :job_applications, [:user_id, :job_id], unique: true
  end
end
