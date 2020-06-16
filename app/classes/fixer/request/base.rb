# frozen_string_literal: true

module Fixer
  class Request::Base
    def initialize
      fixer_settings = Settings::Fixer.instance
      @api_key = fixer_settings.api_key
    end

    def base_url
      'http://data.fixer.io/api'
    end

    private

    def specific_date_to_string_format(date)
      date.strftime('%Y-%m-%d')
    end
  end
end
