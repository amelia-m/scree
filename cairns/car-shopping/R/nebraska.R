# Nebraska sales tax and yearly registration costs for a passenger car.
# Settings below are dated; refresh them by hand from the sources named.

# Neb. Rev. Stat. 60-3,187(3)(a), read 2026-12-02: base motor vehicle tax by
# MSRP when new. Each row is the lower bound of a band and its base tax; the
# last row is "$100,000 and over".
ne_base_tax_table <- data.frame(
  msrp_from = c(0, 4000, 6000, 8000, 10000, 12000 + 2000 * (0:43), 100000),
  base_tax = c(25, 35, 45, 60, 100, 140 + 40 * (0:43), 1900)
)

# 60-3,187(2), read 2026-12-02: share of the base tax due in each registration
# year (year 1 is the current model year). Year 14 and later pay nothing.
ne_age_fraction <- c(
  1.00,
  0.90,
  0.80,
  0.70,
  0.60,
  0.51,
  0.42,
  0.33,
  0.24,
  0.15,
  0.15,
  0.07,
  0.07
)

# Nebraska DMV registration page, read 2026-12-02: yearly alternative fuel fees.
ne_alternative_fuel_fee <- c(gas = 0, hybrid = 0, phev = 75, ev = 150)

ne_base_tax <- function(msrp_when_new) {
  stopifnot(
    is.numeric(msrp_when_new),
    length(msrp_when_new) == 1,
    msrp_when_new >= 0
  )
  i <- findInterval(msrp_when_new, ne_base_tax_table$msrp_from)
  ne_base_tax_table$base_tax[i]
}

# 60-3,190(4): fee by MSRP band, and (3): the age scaling, which does not apply
# below $20,000.
ne_motor_vehicle_fee <- function(msrp_when_new, registration_year_index) {
  if (msrp_when_new < 20000) {
    return(5)
  }
  base <- if (msrp_when_new < 40000) 20 else 30
  fraction <- if (registration_year_index <= 5) {
    1.00
  } else if (registration_year_index <= 10) {
    0.70
  } else {
    0.35
  }
  round_cents(base * fraction)
}

# One year's registration bill: motor vehicle tax and fee, alternative fuel
# fee, registration fee and the per-registration fund fees. Wheel tax, plates,
# title and the one-time tire fee are not included.
# newer_than_current_model_year: a car registered before its model year is
# current pays 95% of the first-year tax in its second period (60-3,187(6))
# and the first-year fee for six periods (60-3,190(9)).
ne_yearly_registration <- function(
  msrp_when_new,
  registration_year_index,
  powertrain = c("gas", "hybrid", "phev", "ev"),
  newer_than_current_model_year = FALSE,
  registration_fee = 15,
  per_registration_fund_fees = 5.5
) {
  powertrain <- match.arg(powertrain)
  year <- registration_year_index
  stopifnot(year >= 1, year == round(year))
  base <- ne_base_tax(msrp_when_new)

  fraction <- if (newer_than_current_model_year && year == 2) {
    0.95
  } else if (year <= length(ne_age_fraction)) {
    ne_age_fraction[year]
  } else {
    0
  }
  tax <- round_cents(base * fraction)

  fee_year <- if (newer_than_current_model_year && year <= 6) 1 else year
  fee <- ne_motor_vehicle_fee(msrp_when_new, fee_year)
  alt <- unname(ne_alternative_fuel_fee[powertrain])

  list(
    motor_vehicle_tax = tax,
    motor_vehicle_fee = fee,
    alternative_fuel_fee = alt,
    total_yearly = round_cents(
      tax + fee + alt + registration_fee + per_registration_fund_fees
    )
  )
}

# Nebraska sales tax on a purchase, following Form 6 (Rev. 9-2025) lines 1-6.
# taxable_dealer_charges (a doc fee, for example) are taxed with the price.
# A trade-in reduces the base only if it is an owned vehicle, not a returned
# lease. A manufacturer rebate reduces it only if assigned to the dealer at
# the time of sale. Form 6 computes the state and local lines separately but
# states no rounding rule; each is rounded to cents here (assumption, see
# fixtures/fixtures.md, Still unverified). Vectorised over prices and
# amounts; the three yes/no switches are single values.
ne_sales_tax <- function(
  vehicle_price,
  state_rate,
  local_rate,
  taxable_dealer_charges = 0,
  trade_in_allowance = 0,
  trade_in_is_returned_lease = FALSE,
  manufacturer_rebate = 0,
  rebate_assigned_to_dealer_at_sale = FALSE
) {
  trade <- if (trade_in_is_returned_lease) 0 else trade_in_allowance
  rebate <- if (rebate_assigned_to_dealer_at_sale) manufacturer_rebate else 0
  base <- pmax(0, vehicle_price + taxable_dealer_charges - trade - rebate)
  state_tax <- round_cents(base * state_rate)
  local_tax <- round_cents(base * local_rate)
  list(
    tax_base = base,
    state_tax = state_tax,
    local_tax = local_tax,
    total_sales_tax = round_cents(state_tax + local_tax)
  )
}
