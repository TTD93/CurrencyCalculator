# frozen_string_literal: true

module Fixer
  class Response::Error
    attr_accessor :error_hash,
                  :error_code,
                  :error_type,
                  :error_info

    def initialize(response)
      @error_hash = response.fetch('error')
      @error_code = @error_hash&.fetch('code')
      @error_type = @error_hash&.fetch('type')
      @error_info = @error_info&.fetch('info')
    end
  end
end
