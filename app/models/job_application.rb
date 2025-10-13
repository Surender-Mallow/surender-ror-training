class JobApplication < ApplicationRecord
    belongs_to :user
    belongs_to :job
    
    enum :status,  { applied: 0, interview: 1, hired: 2, rejected: 3 }

    validates_uniqueness_of :user_id, scope: :job_id, message: "You have already applied to this job."
end
