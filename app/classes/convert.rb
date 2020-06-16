# frozen_string_literal: true

class Convert
  def self.perform!(from_currency:, to_currency:, amount:, date:)
    from_currency_rate_cents = Currency.find_by(code: from_currency, date: date)&.rate_cents
    to_currency_rate_cents = Currency.find_by(code: to_currency, date: date)&.rate_cents

    if from_currency_rate_cents.nil? || to_currency_rate_cents.nil?
      json_response =
        begin
          Fixer::Request::Endpoint.new.fetch_currencies_in_euros(currencies: [from_currency, to_currency],
                                                                 date: date)
        rescue RestClient::ExceptionWithResponse, RestClient::Response, Errno::ECONNREFUSED => e
          raise "Something went wrong with the request to Fixer, error: #{e.inspect}"
        end

      fixer_response = Fixer::Response::Parser.new(json_response)
      unless fixer_response.success
        fixer_error = Fixer::Response::Error.new(json_response)
        raise 'Something went wrong, we got the following error message back from Fixer'\
            "Code: #{fixer_error&.error_code},"\
            "type: #{fixer_error&.error_type}, description: #{fixer_error&.error_info}"
      end
      from_currency_rate = fixer_response.rates[from_currency]
      to_currency_rate = fixer_response.rates[to_currency]
    else
      from_currency_rate = from_currency_rate_cents / 100.0
      to_currency_rate = to_currency_rate_cents / 100.0
    end

    convert_amount(amount: amount,
                   from_currency_rate: from_currency_rate,
                   to_currency_rate: to_currency_rate)
  end

  class << self
    def convert_amount(from_currency_rate:, to_currency_rate:, amount:)
      currency_rate = BigDecimal(from_currency_rate.to_s) / BigDecimal(to_currency_rate.to_s)

      ((BigDecimal(amount) * currency_rate)).round(2).to_f
    end
  end
end
