# spec/jobs/daily_billing_job_spec.rb
require "rails_helper"

RSpec.describe DailyBillingJob, type: :job do
  include ActiveJob::TestHelper

  describe "queue" do
    it "usa a fila default" do
      expect(described_class.queue_name).to eq("default")
    end

    it "enfileira na fila default" do
      expect {
        described_class.perform_later
      }.to have_enqueued_job(described_class).on_queue("default")
    end
  end

  describe "#perform" do
    context "quando rescue_invoice_id é informado" do
      it "reprocessa apenas a fatura informada com o 1º dia do mês/ano da fatura" do
        client_double  = instance_double("Client")
        invoice_double = instance_double(
          "Invoice",
          id: 42,
          year: 2025,
          month: 9,
          client: client_double
        )

        expect(Invoice).to receive(:find).with(42).and_return(invoice_double)

        expected_date = Date.new(2025, 9, 1)
        expect(Billing::BillingService)
          .to receive(:process_client_invoice)
                .with(client_double, expected_date)

        described_class.perform_now(rescue_invoice_id: 42)
      end
    end

    context "quando rescue_invoice_id NÃO é informado" do
      it "executa o faturamento diário para a data atual" do
        travel_to Date.new(2025, 9, 16) do
          expect(Billing::DailyBillingService)
            .to receive(:call)
                  .with(date: Date.current)

          described_class.perform_now
        end
      end
    end
  end
end
