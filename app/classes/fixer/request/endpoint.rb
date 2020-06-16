# frozen_string_literal: true

module Fixer
  class Request::Endpoint < Fixer::Request::Base
    # As our access is limited, we've to wing it a bit. What we'll do is convert the currency by our only available
    # currency EUR as we know what everything is in EUR it should be possible.
    def fetch_currencies_in_euros(currencies: nil, date: Date.current)
      JSON.parse(RestClient.get("#{base_url}/#{specific_date_to_string_format(date)}",
                                params: {
                                  access_key: @api_key,
                                  symbols: currencies&.join(', ')
                                }))
    end

    # NB! The free subscription is limited, so we can't use this. Remove later
    # def convert_currency(from:, to:, amount:, date: Date.current)
    #   JSON.parse(RestClient.get("#{base_url}/convert",
    #                             params: {
    #                               access_key: @api_key,
    #                               from: from,
    #                               to: to,
    #                               amount: amount,
    #                               date: specific_date_to_string_format(date)
    #                             }))
    # end

    def fetch_all_currencies_for_current_date
      JSON.parse(RestClient.get("#{base_url}/latest", params: { access_key: @api_key }))
    end
  end
end
