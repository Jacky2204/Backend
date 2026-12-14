class User < ApplicationRecord
  has_secure_password

  # These are options 
  enum:role,{
    admin:0,
    user:1,
  }

  # Association: 1 to many
  # 1 user has many tasks
  # tasks deletes when user delete (dependent)
  has_many :tasks, dependent: :destroy

  # validations , required , unique
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
