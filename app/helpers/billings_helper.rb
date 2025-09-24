module BillingsHelper
  def badge(inv)
    case inv.status
    when "paid"   then "bg-green-100 text-green-800"
    when "failed" then "bg-red-100 text-red-800"
    else                "bg-gray-100 text-gray-800"
    end
  end
end
