# frozen_string_literal: true

class CurrenciesController < ApplicationController
  def convert
    covert_form_object = FormObject::Convert.new(params: convert_params)
    if covert_form_object.valid?
      converted_amount = Convert.perform!(to_currency: covert_form_object.to_currency,
                                          from_currency: covert_form_object.from_currency,
                                          amount: covert_form_object.amount,
                                          date: covert_form_object.date)
      render json: { status: :success, response: converted_amount }
    else
      render json: { status: :unprocessable_entity, error: covert_form_object.errors }
    end
  end

  def chart
    rates_form_object = FormObject::Currency::Chart.new(params: chart_params)
    currencies = if rates_form_object.valid?
                   currencies_within_period =
                     Currency.where(code: rates_form_object.code).covering(beginning_on: rates_form_object.beginning_on,
                                                                           ending_on: rates_form_object.ending_on)
                   if rates_form_object.base_code.present?
                     currencies_within_period = currencies_within_period.where(base_code: rates_form_object.base_code)
                   end
                   currencies_within_period
                 else
                   Currency.where(code: 'NOK')
                 end

    first_currency_code = currencies.first
    @base_code = first_currency_code.base_code
    @code = first_currency_code.code
    @chart_data = currencies&.map do |currency|
      [currency.date, currency.rate_cents / 100.0]
    end
    render :'currencies/chart'
  end

  def chart_params
    params.permit(:code,
                  :beginning_on,
                  :ending_on,
                  :base_code)
  end

  def convert_params
    params.require(:currency).permit(:from_currency,
                                     :to_currency,
                                     :amount,
                                     :date)
  end
end
