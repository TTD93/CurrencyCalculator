# frozen_string_literal: true

RSpec.describe Currency::Convert do
  let(:date) { Faker::Date }
  let(:from_currency) { Faker::Currency }
  let(:to_currency) { Faker::Currency }
  let(:amount) { 100 }
  let(:converted_amount) do
    described_class.perform!(from_currency: from_currency,
                             to_currency: to_currency,
                             amount: amount,
                             date: date)
  end

  xit 'succeeds to convert from NOK to SEK' do
  end
end
