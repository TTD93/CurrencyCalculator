# frozen_string_literal: true

module Settings
  class Fixer < Settings::Base
    env 'FIXER'

    def api_key
      settings['api_key']
    end
  end
end
