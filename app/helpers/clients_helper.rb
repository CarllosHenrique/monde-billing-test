module ClientsHelper
  def payment_method_options
    Payment::PaymentRegistry.options_for_select
  end
end
