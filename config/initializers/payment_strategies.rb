Rails.configuration.to_prepare do
  Dir.glob(Rails.root.join("app/services/payment/strategies/*.rb")).each do |file|
    require file
  end
end
