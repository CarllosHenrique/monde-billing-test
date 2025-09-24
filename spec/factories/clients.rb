# == Schema Information
#
# Table name: clients
#
#  id                 :integer          not null, primary key
#  name               :string
#  email              :string
#  due_day            :integer
#  payment_method_key :string
#  created_at         :datetime         not null
#  updated_at         :datetime         not null
#

FactoryBot.define do
  factory :client do
    name  { Faker::Name.name }
    email { Faker::Internet.email }
    due_day { Faker::Number.between(from: 1, to: 28) }
    payment_method_key { "card" }
  end
end
