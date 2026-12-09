# Dated default settings for the cost comparison. Each is refreshed by hand
# from the source named; every value can be overridden in a function call.
# Decisions behind them: cairn README, "Decisions", Amelia 2026-12-06 ("Y 1-9").
# Every value's source link, and which values are our own assumptions, are in
# R/sources.R (cost_sources), which the app shows to its users.

# Experian's blog page "Average Car Loan Interest Rates by Credit Score"
# (https://www.experian.com/blogs/ask-experian/average-car-loan-interest-rates-by-credit-score/)
# (Q2 2026 data, from Experian's State of the Automotive Finance Market),
# average APR by VantageScore 4.0 tier, as a percent (blog table dated
# 2026-11-13; see research/2026-12-01-financing.md). Rows run from best to
# worst tier.
experian_tiers <- data.frame(
  tier = c("super_prime", "prime", "near_prime", "subprime", "deep_subprime"),
  score = c("781+", "661-780", "601-660", "501-600", "300-500"),
  new_apr = c(4.41, 6.15, 9.71, 13.52, 16.11),
  used_apr = c(6.29, 8.81, 13.93, 19.10, 21.62)
)
experian_as_of <- "Q2 2026 (page dated 2026-11-13)"

# Depreciation bands: first-year drop d1 and yearly rate d after it.
# Typical is our fit to BLS ages 1 to 5 (Monthly Labor Review 2024,
# https://www.bls.gov/opub/mlr/2024/article/a-consumption-measure-for-automobiles.htm,
# read from Amelia's saved copy). Slower is the midpoint between that fit and
# an AutoFinder fit (research/2026-12-01-depreciation.md). Faster is a
# symmetric step beyond BLS: an assumption (judgement, no source).
# Basis: expected sale value, close to a trade-in offer.
depreciation_bands <- data.frame(
  band = c("slower", "typical", "faster"),
  d1 = c(0.192, 0.230, 0.268),
  d = c(0.096, 0.125, 0.154)
)

# AAA Your Driving Costs 2026 brochure
# (https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf):
# change in yearly depreciation for 5,000 miles a year below or above 15,000
# ($419 and $484, weighted average).
mileage_reference_miles <- 15000
mileage_rate_below <- 419 / 5000 # dollars of value kept per mile under
mileage_rate_above <- 484 / 5000 # dollars of value lost per mile over

# AAA 2026 brochure: maintenance, repairs and tires, cents per mile, by
# category (5 years and 75,000 miles, new cars).
aaa_maintenance_cents_per_mile <- c(
  small_sedan = 11.10,
  medium_sedan = 11.42,
  subcompact_suv = 11.62,
  compact_suv = 12.06,
  medium_suv = 12.16,
  midsize_pickup = 11.26,
  half_ton_pickup = 11.82,
  weighted_average = 11.73
)

# Argonne National Laboratory, ANL/ESD-21/4 (2021), Eq. 3.13 and Table 3.17
# (https://afdc.energy.gov/files/u/publication/total_cost_of_ownership_quantification.pdf):
# repair cost per mile in year i = v * p * a_i * exp(0.00002 * MSRP), in 2019
# dollars. Used from year 6 of the car's age, on top of AAA's figure: that
# combination is our assumption, not Argonne's.
argonne_vehicle_type <- c(car = 1.00, suv = 0.91, pickup = 0.70)
argonne_powertrain <- c(gas = 1.00, hybrid = 0.91, phev = 0.86, ev = 0.67)

# Ratio of the CPI for motor vehicle maintenance and repair (BLS series
# CUUR0000SETD, US city average, not seasonally adjusted) now to its 2019
# annual average. From the BLS data page Amelia saved on 2026-12-08 (data
# extracted December 8, 2026; the BLS API refused agents on 2026-12-06 and
# 2026-12-09): October 2026 is 471.387; the 2019 months average 296.000 (the
# page has no annual column; its two half-year averages, 293.750 and 298.250,
# give the same). Refresh with the latest month.
argonne_cpi_ratio <- 471.387 / 296.000
argonne_cpi_ratio_as_of <- "2026-10"

# Opportunity cost of cash tied up in a car: an assumption (judgement, no
# source).
default_savings_rate <- 0.04

# Values the app uses as fixed figures or input defaults. Each has a row in
# R/sources.R saying where it comes from or that it is an assumption;
# tests/testthat/test-sources.R checks the two agree.
ne_state_sales_rate <- 0.055 # Department of Revenue rate chart
default_local_sales_rate <- 0.015 # Omaha's rate (see sources.R)
default_gas_price <- 3.19 # EIA Midwest weekly, $3.187 week of 2026-11-30
default_gas_growth <- 0.02 # assumption (judgement)
default_elec_price <- 0.13 # EIA Nebraska residential, 13.87 cents, rounded down
default_insurance <- 1345 # NAIC 2024 Nebraska average combined premium
default_doc_fee <- 300 # assumption (judgement)
default_disposition_fee <- 395 # Stellantis Financial Services
default_overage_per_mile <- 0.15 # Toyota Financial Services
