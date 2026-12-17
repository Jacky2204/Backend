class Task < ApplicationRecord
  belongs_to :user

  enum :status, {
    Pending: 0,
    In_Progress: 1,
    Completed: 2
  }

  enum :priority, {
    Low: 0,
    Medium: 1,
    High: 2
  }

  validates :title, presence: true
end
