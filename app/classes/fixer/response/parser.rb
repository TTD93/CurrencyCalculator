# frozen_string_literal: true

module Fixer
  class Response::Parser
    attr_accessor :success,
                  :date,
                  :rates,
                  :base

    def initialize(hash)
      @success = hash['success']
      @date = hash['date']
      @rates = hash['rates']&.stringify_keys
      @base = hash['base']
    end
  end
end
