class User < ApplicationRecord
  has_secure_password
  has_many :tasks, dependent: :destroy
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  normalizes :email, with: ->(email) { email.strip.downcase }
  validates :password, length: { minimum: 8 }, allow_nil: true
end
