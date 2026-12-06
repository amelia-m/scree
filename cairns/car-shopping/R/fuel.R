# Yearly energy cost for gas, electric and plug-in hybrid cars.
# Efficiency figures come from EPA (fueleconomy.gov): combined MPG, kWh per
# 100 miles, and for plug-in hybrids the utility factor (the share of miles
# driven on electricity) and the charge-sustaining MPG.

# Blend city and highway figures. MPG combines harmonically (gallons add up);
# kWh per 100 miles combines arithmetically (it is already per mile).
effective_mpg <- function(city_share, city_mpg, highway_mpg) {
  1 / (city_share / city_mpg + (1 - city_share) / highway_mpg)
}
effective_kwh_per_100mi <- function(city_share, city_kwh, highway_kwh) {
  city_share * city_kwh + (1 - city_share) * highway_kwh
}

# Electricity price per kWh, blending home and public charging.
blended_kwh_price <- function(home_price_per_kwh, public_price_per_kwh = 0,
                              public_share = 0) {
  home_price_per_kwh * (1 - public_share) + public_price_per_kwh * public_share
}

fuel_cost_gas <- function(miles_per_year, mpg, gas_price_per_gallon) {
  gallons <- miles_per_year / mpg
  list(gallons = gallons, yearly_cost = round_cents(gallons * gas_price_per_gallon))
}

fuel_cost_ev <- function(miles_per_year, kwh_per_100mi, price_per_kwh) {
  kwh <- miles_per_year * kwh_per_100mi / 100
  list(kwh = kwh, yearly_cost = round_cents(kwh * price_per_kwh))
}

fuel_cost_phev <- function(miles_per_year, utility_factor, kwh_per_100mi,
                           charge_sustaining_mpg, gas_price_per_gallon,
                           price_per_kwh) {
  electric_miles <- miles_per_year * utility_factor
  kwh <- electric_miles * kwh_per_100mi / 100
  gallons <- (miles_per_year - electric_miles) / charge_sustaining_mpg
  electric_cost <- round_cents(kwh * price_per_kwh)
  gas_cost <- round_cents(gallons * gas_price_per_gallon)
  list(
    kwh = kwh, gallons = gallons, electric_cost = electric_cost,
    gas_cost = gas_cost, yearly_cost = round_cents(electric_cost + gas_cost)
  )
}

# Gas cost over several years with the price rising each year.
# Convention (Amelia, 2026-12-05, "keep all four"): year 1 at today's price,
# growth from year 2. Returns each year's cost (rounded to cents) and the total.
gas_cost_by_year <- function(miles_per_year, mpg, gas_price_per_gallon,
                             gas_price_growth, years) {
  gallons <- miles_per_year / mpg
  costs <- round_cents(
    gallons * gas_price_per_gallon * (1 + gas_price_growth)^(seq_len(years) - 1)
  )
  list(gallons = gallons, cost_by_year = costs, total_cost = round_cents(sum(costs)))
}
