module Billing
  class DailyBillingService
    def self.call(date: Date.current)
      Client.where(due_day: date.day).find_each do |client|
        Billing::BillingService.process_client_invoice(client, date)
      end
    end
  end
end
