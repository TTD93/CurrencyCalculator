# frozen_string_literal: true

require 'singleton'
module Settings
  class Base
    include Singleton

    def self.env(env_name)
      define_method('env_name') do
        env_name
      end
    end

    def enabled?
      ENV[env_name].present?
    end

    def settings
      @settings ||= load_settings(env_name)
    end

    private

    def load_settings(env_name)
      ENV[env_name].present? ? JSON.parse(ENV.fetch(env_name)) : nil
    end
  end
end
