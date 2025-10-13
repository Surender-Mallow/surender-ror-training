class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :company, optional: true
  has_many :job_applications

  enum :user_type,  { job_seeker: 0, employer: 1 }

  accepts_nested_attributes_for :company, reject_if: :all_blank, allow_destroy: true

  validates_presence_of :first_name, :last_name, :email, :user_type

  # Only validate company presence for employers
  validates_presence_of :company, if: :employer?

  # Ensure company attributes are valid for employers
  validates_associated :company, if: :employer?
end
