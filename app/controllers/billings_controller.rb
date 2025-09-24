class BillingsController < ApplicationController
  def run_today
    begin
      DailyBillingJob.perform_now
      redirect_to clients_path, notice: t("billing.run_today.success")
    rescue => e
      redirect_to clients_path, alert: t("billing.run_today.failure")
    end
  end
end
