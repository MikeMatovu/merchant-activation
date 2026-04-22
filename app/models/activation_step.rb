class ActivationStep < ApplicationRecord
  has_many :merchant_steps, dependent: :destroy
  has_many :merchants, through: :merchant_steps

  validates :title, :position, presence: true
  validates :position, uniqueness: true

  scope :ordered, -> { order(:position) }
end
