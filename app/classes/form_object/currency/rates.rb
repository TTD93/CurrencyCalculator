# frozen_string_literal: true

module FormObject
  module Currency
    class Rates < FormObject::Base
      attr_accessor :beginning_on, :ending_on, :code, :base_code

      def initialize(params:)
        @beginning_on = params[:beginning_on]&.to_date
        @ending_on = params[:ending_on]&.to_date
        @code = params[:code]&.upcase
        @base_code = params[:base_code]&.upcase
      end

      validates :beginning_on, :ending_on, :code, presence: true
      validate :dates_should_not_be_in_the_future
      validate :beginning_on_needs_to_be_before_ending_on

      def beginning_on_needs_to_be_before_ending_on
        return if beginning_on.nil? || ending_on.nil? || beginning_on <= ending_on

        errors.add(:beginning_on, I18n.t('errors.rates.beginning_on_needs_to_be_before_ending_on'))
      end

      def dates_should_not_be_in_the_future
        errors.add(:beginning_on, I18n.t('errors.rates.ending_on')) if ending_on&.future?
        errors.add(:beginning_on, I18n.t('errors.rates.date_in_future')) if beginning_on&.future?
      end
    end
  end
end
