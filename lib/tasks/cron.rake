# frozen_string_literal: true

namespace :cron do
  task :import_latest_currencies, %w[date] => :environment do |_t, args|
    date = args[:date]&.to_date
    Rails.logger.info 'Starting to import new currencies from Fixer'
    Fixer::Import.perform!(date: date)
    Rails.logger.info 'Done importing from Fixer'
  end
end
