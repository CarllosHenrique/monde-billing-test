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

require 'rails_helper'

RSpec.describe Client, type: :model do
  it 'should not save without required attributes' do
    client = Client.new
    expect(client.save).to be_falsey
  end

  it 'should save with valid attributes' do
    client = Client.new(name: 'Test Client', email: 'test@example.com', due_day: 15, payment_method_key: 'card')
    expect(client.save).to be_truthy
  end

  it 'due_day should be between 1 and 31' do
    client = Client.new(name: 'Test Client', email: 'test@example.com', due_day: 32, payment_method_key: 'card')
    expect(client.valid?).to be_falsey
    expect(client.errors[:due_day]).to include('não está incluído na lista')

    client.due_day = 15
    expect(client.valid?).to be_truthy
  end
end
