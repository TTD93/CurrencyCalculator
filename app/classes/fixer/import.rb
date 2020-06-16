# frozen_string_literal: true

class Fixer::Import
  def self.perform!(date: nil)
    json_response =
      begin
        if date.present?
          Fixer::Request::Endpoint.new.fetch_currencies_in_euros(date: date)
        else
          Fixer::Request::Endpoint.new.fetch_all_currencies_for_current_date
        end
      rescue RestClient::ExceptionWithResponse, RestClient::Response, Errno::ECONNREFUSED => e
        raise "Something went wrong with the request to Fixer, error: #{e.inspect}"
      end

    fixer_response = Fixer::Response::Parser.new(json_response)
    Currency.transaction do
      fixer_response.rates&.each do |key, value|
        Currency.find_or_create_by!(code: key,
                                    # Here we first convert it to float to ensure the number has decimals
                                    rate_cents: BigDecimal(value.to_f.to_s).round(2) * 100,
                                    date: fixer_response.date,
                                    base_code: fixer_response.base)
      end
    end
  end
end
