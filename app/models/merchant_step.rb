class MerchantStep < ApplicationRecord
  belongs_to :merchant
  belongs_to :activation_step

  enum :status, { pending: "pending", completed: "completed" }

  validates :status, inclusion: { in: statuses.keys }

  def complete!
    update!(status: :completed, completed_at: Time.current, stuck: false, stuck_note: nil)
  end

  def flag_stuck!(note = nil)
    update!(stuck: true, stuck_note: note.presence)
  end
end
