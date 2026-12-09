# One car's total cost from the trial app's inputs, using the engine.
# The app calls compare_car() once per car; tests call it directly.
#
# car: a list with
#   condition "new" or "used"; age (years old at purchase, 0 if new);
#   price (negotiated price); msrp (MSRP when new, for Nebraska's tax and the
#   maintenance formula); powertrain "gas", "hybrid" or "ev"; mpg (gas and
#   hybrid) or kwh_per_100mi (ev); method "cash", "loan" or "lease";
#   down (loan down payment); term (loan months);
#   residual_pct (lease residual as a share of MSRP); allowance (lease miles a
#   year); cash_down (lease cash down); insurance (dollars a year);
#   salvage and exempt (optional, TRUE or FALSE: a salvage title, or an
#   exemption from the motor vehicle tax and fee under 60-3,185).
# shared: a list with years, miles, tier, state_rate, local_rate, gas_price,
#   gas_growth, elec_price, savings_rate, doc_fee, disposition_fee,
#   overage_per_mile, wheel_tax.
# scenario: "conservative", "typical" or "generous" (loan and lease rates).
# band: "slower", "typical" or "faster" (depreciation).
#
# Plug-in hybrids and leases of used cars are not in the trial app: both need
# inputs it does not have yet.
compare_car <- function(car, shared, scenario = "typical", band = "typical") {
  stopifnot(
    car$condition %in% c("new", "used"),
    car$powertrain %in% c("gas", "hybrid", "ev"),
    car$method %in% c("cash", "loan", "lease"),
    scenario %in% c("conservative", "typical", "generous"),
    band %in% depreciation_bands$band
  )
  if (car$method == "lease" && car$condition == "used") {
    stop("compare_car: leases of used cars are not in the trial app")
  }
  years <- shared$years
  miles <- shared$miles
  age <- if (car$condition == "new") 0 else car$age

  tax <- ne_sales_tax(
    car$price,
    shared$state_rate,
    shared$local_rate,
    taxable_dealer_charges = shared$doc_fee
  )$total_sales_tax

  registration <- vapply(
    seq_len(years),
    function(y) {
      ne_yearly_registration(
        car$msrp,
        age + y,
        car$powertrain,
        wheel_tax = shared$wheel_tax,
        salvage_title = isTRUE(car$salvage),
        exempt_from_tax_and_fee = isTRUE(car$exempt)
      )$total_yearly
    },
    numeric(1)
  )
  fuel <- if (car$powertrain == "ev") {
    rep(
      fuel_cost_ev(miles, car$kwh_per_100mi, shared$elec_price)$yearly_cost,
      years
    )
  } else {
    gas_cost_by_year(
      miles,
      car$mpg,
      shared$gas_price,
      shared$gas_growth,
      years
    )$cost_by_year
  }
  running <- yearly_costs(
    years,
    registration = registration,
    fuel = fuel,
    maintenance = maintenance_by_year(
      years,
      miles,
      car$msrp,
      first_age = age + 1,
      powertrain = car$powertrain
    ),
    insurance = car$insurance
  )

  if (car$method == "lease") {
    mf <- money_factor_scenarios(loan_rate_scenarios(shared$tier, "new"))[[
      scenario
    ]]
    rates <- ne_lease_tax_rates(shared$state_rate, shared$local_rate)
    lp <- lease_payment(
      gross_cap_cost = car$price,
      cap_cost_reduction = car$cash_down,
      residual_value = round_cents(car$msrp * car$residual_pct),
      term_months = years * 12,
      money_factor = mf,
      monthly_tax_rate = rates$monthly_tax_rate
    )
    r <- total_cost_lease(
      lp,
      years * 12,
      cash_down = car$cash_down,
      upfront_fees = shared$doc_fee,
      disposition_fee = shared$disposition_fee,
      miles_per_year = miles,
      running = running,
      mileage_allowance_per_year = car$allowance,
      overage_per_mile = shared$overage_per_mile,
      savings_rate = shared$savings_rate,
      signing_tax_rate = rates$signing_tax_rate,
      taxable_signing_fees = shared$doc_fee
    )
    return(list(
      total = r$total_cost,
      per_month = r$per_month,
      per_mile = r$per_mile,
      upfront = r$upfront_cash,
      payments = r$lease_payments,
      monthly_payment = lp$total_monthly_payment,
      rate = sprintf("money factor %.5f", mf),
      resale = 0,
      running = r$running_costs,
      opportunity = r$opportunity_cost,
      underwater = FALSE
    ))
  }

  b <- depreciation_bands[depreciation_bands$band == band, ]
  resale <- if (car$condition == "new") {
    dep_resale_value(car$price, b$d1, b$d, years, miles, years)
  } else {
    max(
      0,
      round_cents(
        dep_used_resale(
          car$msrp,
          b$d1,
          b$d,
          age,
          years,
          car$price
        )$resale_value -
          dep_mileage_adjustment(miles, years)
      )
    )
  }
  loan <- NULL
  rate <- "-"
  monthly <- NA_real_
  if (car$method == "loan") {
    if (car$down >= car$price) {
      stop("the down payment covers the price; choose cash")
    }
    apr <- loan_rate_scenarios(shared$tier, car$condition)[[scenario]]
    loan <- list(
      down_payment = car$down,
      apr = apr / 100,
      term_months = car$term
    )
    monthly <- loan_schedule(car$price - car$down, apr / 100, car$term)$payment
    rate <- sprintf("APR %.2f%%", apr)
  }
  r <- total_cost_buy(
    car$price,
    tax + shared$doc_fee,
    resale,
    years,
    miles,
    running,
    loan = loan,
    savings_rate = shared$savings_rate
  )
  list(
    total = r$total_cost,
    per_month = r$per_month,
    per_mile = r$per_mile,
    upfront = r$upfront_cash,
    payments = r$loan_payments,
    monthly_payment = monthly,
    rate = rate,
    resale = resale,
    running = r$running_costs,
    opportunity = r$opportunity_cost,
    underwater = r$underwater_at_sale
  )
}

# Totals for every rate scenario and depreciation band, to show a range.
compare_car_range <- function(car, shared) {
  grid <- expand.grid(
    scenario = c("conservative", "typical", "generous"),
    band = depreciation_bands$band,
    stringsAsFactors = FALSE
  )
  totals <- mapply(
    function(s, b) compare_car(car, shared, s, b)$total,
    grid$scenario,
    grid$band
  )
  c(low = min(totals), high = max(totals))
}
