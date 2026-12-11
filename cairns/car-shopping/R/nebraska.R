# Nebraska sales tax and yearly registration costs for a passenger car.
# Settings below are dated; refresh them by hand from the sources named.

# Neb. Rev. Stat. 60-3,187(3)(a)
# (https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187),
# read 2026-12-02: base motor vehicle tax by MSRP when new. Each row is the
# lower bound of a band and its base tax; the last row is "$100,000 and over".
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

# Nebraska DMV, "Registration Fees and Taxes" (https://dmv.nebraska.gov/node/514),
# read 2026-12-02 and checked 2026-12-09: yearly alternative fuel fees.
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

# City of Lincoln, Wheel Tax page (https://lincoln.ne.gov/WheelTax), read
# 2026-12-09: "A car owner pays $74 per year in Wheel Tax." Other cities differ
# ($10 to $370 by the DMV's 2025 report); see ne_wheel_tax_cities below, and
# pass any amount as wheel_tax. Amelia, 2026-12-09, chose "Input, Lincoln default"; the
# engine argument defaults to 0 so that existing results do not change, and the
# interface supplies this value as the input's default.
ne_wheel_tax_lincoln <- 74

# Yearly wheel tax for a passenger car by city, for the app's city list.
# Cities set it by ordinance (18-1214; 14-109 for Omaha) and it applies only
# inside city limits, not the extraterritorial zone (18-1214(3)). There is no
# state list: the DMV's 2025 report says only that "Wheel Tax is charged
# annually by several cities ranging from $10 to $370". Searched 2026-12-09;
# status says how far each figure is confirmed.
ne_wheel_tax_cities <- data.frame(
  city = c("Lincoln", "Omaha", "Hastings", "Grand Island"),
  amount = c(74, 50, 12, 0),
  # Local sales tax rate, from the Department of Revenue's rate chart effective
  # 2027-01-01 (see local_sales_tax in R/sources.R), read 2026-12-10; refresh
  # with the chart each quarter (README open item "Local rate refresh"). It is
  # charged by the address where the car is registered (Form 6, line 6).
  local_sales_rate = c(0.0175, 0.015, 0.015, 0.02),
  status = c(
    "confirmed",
    "unconfirmed",
    "unconfirmed",
    "unconfirmed"
  ),
  source = c(
    "City of Lincoln Wheel Tax page (lincoln.ne.gov/WheelTax), read 2026-12-09: \"A car owner pays $74 per year in Wheel Tax.\"",
    "City of Omaha Finance Department wheel tax FAQ, per search summaries 2026-12-09 (\"The basic wheel tax is $50\"); the city's pages answered 403 to agents, so not read directly",
    "A Lincoln Journal Star article comparing cities, per a search summary 2026-12-09; the article answered 429 to agents, so not read directly",
    "Platte Institute, \"Sticker shock\" (platteinstitute.org/?p=553), read 2026-12-09: Grand Island voters replaced the wheel tax with a higher local sales tax; the city's own code not read"
  ),
  stringsAsFactors = FALSE
)

# 60-3,187(8), read 2026-12-09: a car whose title must be branded previous
# salvage has its motor vehicle tax "reduced by twenty-five percent".
ne_salvage_tax_share <- 0.75

# Share of the base tax and the age category for the fee in one registration
# period. registration_year_index is the registration period: 1 is the first.
# The schedules go by age category, and "Current model year vehicles are
# designated as first-year motor vehicles" (60-3,187(5), 60-3,190(8)). For an
# ordinary car the category equals the period. A car newer than the current
# model year is one category behind: period 1 pays the initial tax (60-3,187(6)),
# period 2 is its first-year (current model year) period, where (6) sets 95% of
# the initial tax, and period k >= 3 is age category k - 1. The fee follows the
# same shift, which gives the initial fee for periods 1 to 6 (60-3,190(9)) and
# the sixth-year fraction from period 7. Reading of 2026-12-09; it assumes the
# current model year advances once per registration period (see fixtures.md).
ne_tax_fraction <- function(registration_year_index, newer = FALSE) {
  year <- registration_year_index
  if (newer && year <= 2) {
    return(if (year == 1) 1.00 else 0.95)
  }
  category <- if (newer) year - 1 else year
  if (category <= length(ne_age_fraction)) ne_age_fraction[category] else 0
}

ne_fee_age_category <- function(registration_year_index, newer = FALSE) {
  if (newer) max(1, registration_year_index - 1) else registration_year_index
}

# One year's registration bill: motor vehicle tax and fee, alternative fuel
# fee, registration fee, the per-registration fund fees and any city wheel tax.
# Plates, title and the one-time tire fee are not included.
# newer_than_current_model_year: see ne_tax_fraction() above.
# salvage_title: the tax (not the fee) is cut by 25% (60-3,187(8)); the tax is
# rounded to cents once, after the cut (no rounding rule is stated).
# exempt_from_tax_and_fee: a car exempt under 60-3,185 (one car of a qualifying
# disabled veteran, for example) pays no motor vehicle tax, and 60-3,190(1)
# exempts it from the fee too. The registration fee, fund fees, alternative
# fuel fee and wheel tax are still charged: "The exemption only applies to the
# Motor Vehicle Tax and Motor Vehicle Fee. All other taxes and fees (e.g. plate
# fee, sales tax, wheel tax, etc.) still need to be paid." (Nebraska Department
# of Veterans' Affairs, veterans.nebraska.gov/vehicletax, read 2026-12-09).
# wheel_tax: yearly city wheel tax in dollars (ne_wheel_tax_lincoln for
# Lincoln); added to the total as is.
ne_yearly_registration <- function(
  msrp_when_new,
  registration_year_index,
  powertrain = c("gas", "hybrid", "phev", "ev"),
  newer_than_current_model_year = FALSE,
  registration_fee = 15,
  per_registration_fund_fees = 5.5,
  wheel_tax = 0,
  salvage_title = FALSE,
  exempt_from_tax_and_fee = FALSE
) {
  powertrain <- match.arg(powertrain)
  year <- registration_year_index
  stopifnot(
    year >= 1,
    year == round(year),
    is.numeric(wheel_tax),
    length(wheel_tax) == 1,
    wheel_tax >= 0,
    is.logical(salvage_title),
    length(salvage_title) == 1,
    is.logical(exempt_from_tax_and_fee),
    length(exempt_from_tax_and_fee) == 1
  )
  newer <- isTRUE(newer_than_current_model_year)
  base <- ne_base_tax(msrp_when_new)

  fraction <- ne_tax_fraction(year, newer)
  if (salvage_title) {
    fraction <- fraction * ne_salvage_tax_share
  }
  tax <- round_cents(base * fraction)
  fee <- ne_motor_vehicle_fee(msrp_when_new, ne_fee_age_category(year, newer))
  if (exempt_from_tax_and_fee) {
    tax <- 0
    fee <- 0
  }
  alt <- unname(ne_alternative_fuel_fee[powertrain])

  list(
    motor_vehicle_tax = tax,
    motor_vehicle_fee = fee,
    alternative_fuel_fee = alt,
    wheel_tax = wheel_tax,
    total_yearly = round_cents(
      tax +
        fee +
        alt +
        registration_fee +
        per_registration_fund_fees +
        wheel_tax
    )
  )
}

# Sales tax rates on a Nebraska lease. Normally the lessee pays state and local
# tax on each payment and on taxable amounts at signing (Department of Revenue
# guide 6-373). A lessor may instead, with Department approval (Form 15), pay
# sales tax on the vehicle's cost up front, for leases of a year or more; then
# no tax is charged on the payments (316 NAC 1-019.07). Pass the results as
# lease_payment()'s monthly_tax_rate and the lease total's signing_tax_rate.
# What the lessor paid is its own cost: when it is passed on, it is inside the
# gross cap cost on the contract, which the user enters, so nothing is added
# here. The yearly motor vehicle tax is paid by the lessee at registration
# either way, so ne_yearly_registration() does not change.
ne_lease_tax_rates <- function(
  state_rate,
  local_rate,
  lessor_paid_tax_up_front = FALSE
) {
  stopifnot(
    state_rate >= 0,
    local_rate >= 0,
    is.logical(lessor_paid_tax_up_front),
    length(lessor_paid_tax_up_front) == 1
  )
  rate <- if (lessor_paid_tax_up_front) 0 else state_rate + local_rate
  list(monthly_tax_rate = rate, signing_tax_rate = rate)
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

# A buyer's yearly wheel tax and local sales tax rate from their city choice:
# a listed city takes both from ne_wheel_tax_cities; "none" (outside any city
# with a wheel tax) pays no wheel tax and the local rate entered; "other"
# takes both as entered. local_rate_entered is a decimal (0.015 for 1.5%).
ne_city_local_costs <- function(city, wheel_tax_entered, local_rate_entered) {
  stopifnot(is.character(city), length(city) == 1)
  if (city == "other") {
    return(list(wheel_tax = wheel_tax_entered, local_rate = local_rate_entered))
  }
  if (city == "none") {
    return(list(wheel_tax = 0, local_rate = local_rate_entered))
  }
  row <- ne_wheel_tax_cities[ne_wheel_tax_cities$city == city, ]
  if (nrow(row) != 1) {
    stop(sprintf("no rates listed for '%s'; choose Other city", city))
  }
  list(wheel_tax = row$amount, local_rate = row$local_sales_rate)
}
