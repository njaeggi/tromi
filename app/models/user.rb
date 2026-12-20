# frozen_string_literal: true

class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :material_quantity_logs, class_name: "Material::QuantityLog", dependent: :restrict_with_exception

  validates :first_name, :last_name, presence: true
  validates :email_address, presence: true,
                            uniqueness: true,
                            format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true }
  validates :password, length: { minimum: 15 }, allow_nil: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  scope :active, -> { where(deactivated_at: nil) }

  def to_s = "#{first_name} #{last_name}"

  def active? = deactivated_at.nil?

  def activate! = update!(deactivated_at: nil)

  def deactivate!
    transaction do
      update!(deactivated_at: Time.current)
      sessions.destroy_all
    end
  end
end
