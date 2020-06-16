# frozen_string_literal: true

module FormObject
  class Convert < FormObject::Base
    attr_accessor :to_currency, :from_currency, :amount, :date

    def initialize(params:)
      @to_currency = params[:to_currency]&.upcase
      @from_currency = params[:from_currency]&.upcase
      @amount = params[:amount]
      @date = params[:date]&.to_date
    end

    validates :date, :amount, :from_currency, :to_currency, presence: true
    validate :date_should_not_be_in_the_future

    def date_should_not_be_in_the_future
      return unless date&.future?

      errors.add(:date, I18n.t('errors.convert.date_in_future'))
    end
  end
end
