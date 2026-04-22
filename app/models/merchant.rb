class Merchant < ApplicationRecord
  has_many :merchant_steps, dependent: :destroy
  has_many :activation_steps, through: :merchant_steps

  before_create :generate_token

  validates :name, :email, :business_name, presence: true
  validates :token, uniqueness: true

  def progress
    total = merchant_steps.count
    return { completed: 0, total: 0 } if total.zero?

    completed = merchant_steps.completed.count
    { completed: completed, total: total }
  end

  def fully_activated?
    merchant_steps.joins(:activation_step)
                  .where(activation_steps: { required: true })
                  .where.not(status: :completed)
                  .none?
  end

  def stuck?
    merchant_steps.where(stuck: true).exists?
  end

  def stuck_on
    merchant_steps.where(stuck: true)
                  .joins(:activation_step)
                  .order("activation_steps.position")
                  .first
                  &.activation_step
                  &.title
  end

  def activation_status
    if fully_activated?
      "Activated"
    elsif stuck?
      "Stuck"
    elsif merchant_steps.completed.any?
      "In Progress"
    else
      "Not Started"
    end
  end

  def days_since_onboarding
    return nil unless onboarded_at
    ((Time.current - onboarded_at) / 1.day).floor
  end

  private

  def generate_token
    self.token = loop do
      candidate = SecureRandom.urlsafe_base64(16)
      break candidate unless Merchant.exists?(token: candidate)
    end
  end
end
