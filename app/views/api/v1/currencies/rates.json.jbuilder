json.array! @currencies do |currency|
  json.code currency.code
  json.rate currency.rate_cents / 100.0
  json.date currency.date
  json.base_code currency.base_code
end
