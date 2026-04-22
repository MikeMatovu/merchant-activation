class DashboardController < ApplicationController
  def index
    @merchants = Merchant.includes(merchant_steps: :activation_step).all

    @total     = @merchants.count
    @activated = @merchants.count(&:fully_activated?)
    @stuck     = @merchants.count { |m| !m.fully_activated? && m.stuck? }
    @in_progress = @merchants.count do |m|
      !m.fully_activated? && !m.stuck? && m.merchant_steps.any?(&:completed?)
    end
  end
end
