class MerchantsController < ApplicationController
  before_action :find_merchant
  before_action :find_merchant_step, only: %i[complete stuck]

  def show
    @merchant_steps = @merchant.merchant_steps
                                .includes(:activation_step)
                                .joins(:activation_step)
                                .order("activation_steps.position")
    @progress = @merchant.progress
    @all_required_done = @merchant.fully_activated?
  end

  def complete
    @merchant_step.complete!
    redirect_to merchant_path(@merchant.token)
  end

  def stuck
    @merchant_step.flag_stuck!(params[:stuck_note])
    redirect_to merchant_path(@merchant.token)
  end

  private

  def find_merchant
    @merchant = Merchant.find_by(token: params[:token])
    render "errors/not_found", status: :not_found unless @merchant
  end

  def find_merchant_step
    @merchant_step = @merchant.merchant_steps.find_by(activation_step_id: params[:id])
    redirect_to merchant_path(@merchant.token) unless @merchant_step
  end
end
