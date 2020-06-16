# frozen_string_literal: true

module Api
  module V1
    class CurrenciesController < ApplicationController
      def convert
        covert_form_object = FormObject::Convert.new(params: convert_params)
        if covert_form_object.valid?
          converted_amount = Convert.perform!(to_currency: covert_form_object.to_currency,
                                              from_currency: covert_form_object.from_currency,
                                              amount: covert_form_object.amount,
                                              date: covert_form_object.date)
          render json: { status: :success, data: converted_amount }
        else
          render json: { status: :unprocessable_entity, error: covert_form_object.errors }
        end
      end

      def rates
        rates_form_object = FormObject::Currency::Rates.new(params: rates_params)
        if rates_form_object.valid?
          @currencies =
            Currency.where(code: rates_form_object.code).covering(beginning_on: rates_form_object.beginning_on,
                                                                  ending_on: rates_form_object.ending_on)
          if rates_form_object.base_code.present?
            @currencies = @currencies.where(base_code: rates_form_object.base_code)
          end
        else
          render json: { status: :unprocessable_entity, error: rates_form_object.errors }
        end
      end

      def rates_params
        params.permit(:code,
                      :beginning_on,
                      :ending_on,
                      :base_code)
      end

      def convert_params
        params.permit(:from_currency,
                      :to_currency,
                      :amount,
                      :date)
      end
    end
  end
end
