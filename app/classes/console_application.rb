# frozen_string_literal: true

# rubocop:disable Rails/Output
class ConsoleApplication
  def self.perform!
    puts 'Please enter the first currency code you would like to use'
    from_currency = STDIN.gets.chomp
    puts 'Please enter the currency code you want the first currency to convert to'
    to_currency = STDIN.gets.chomp
    puts "Please enter an amount, it'll be set in the first currency"
    amount_to_convert = STDIN.gets.chomp
    puts 'Please enter the date you want the currency to be from'
    date_of_currency = STDIN.gets.chomp

    params = { from_currency: from_currency,
               to_currency: to_currency,
               amount: amount_to_convert,
               date: date_of_currency }
    covert_form_object = FormObject::Convert.new(params: params)

    unless covert_form_object.valid?
      raise "Something went wrong, please look at the errors: #{covert_form_object.errors}"
    end

    converted_amount = Convert.perform!(to_currency: covert_form_object.to_currency,
                                        from_currency: covert_form_object.from_currency,
                                        amount: covert_form_object.amount,
                                        date: covert_form_object.date)

    puts "#{amount_to_convert} #{from_currency} is #{converted_amount} in #{to_currency}"
  end
end
# rubocop:enable Rails/Output
