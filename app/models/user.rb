class User < ApplicationRecord
  has_secure_password validations: false
  has_many :sessions, dependent: :destroy

  include CoolId::Model
  cool_id prefix: "usr", id_field: :uid

  validates :password_digest, presence: true, unless: -> { provider.present? }
  validates :password, confirmation: true, allow_blank: true
  validates :uid, uniqueness: { message: "There is already a user with this ID. Please try again later, and contact us if the issue persists." }
  validates :email_address, presence: true
  validates :first_name, presence: true
  validates :last_name, presence: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }
  normalizes :first_name, with: ->(n) { n.titlecase }
  normalizes :last_name, with: ->(n) { n.titlecase }
end
