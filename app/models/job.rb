class Job < ApplicationRecord
    belongs_to :company
    has_many :job_applications

    validates_presence_of :title, :description, :location, :salary
    validates_numericality_of :salary, greater_than: 0
end
