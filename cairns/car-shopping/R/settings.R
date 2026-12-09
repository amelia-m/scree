# Dated default settings for the cost comparison. Each is refreshed by hand
# from the source named; every value can be overridden in a function call.
# Decisions behind them: cairn README, "Decisions", Amelia 2026-12-06 ("Y 1-9").

# Experian's blog page "Average Car Loan Interest Rates by Credit Score"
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
# Typical is the BLS ages 1 to 5 fit; slower is the midpoint the depreciation
# note proposed; faster is a symmetric step beyond BLS (judgement, no source).
# Basis: expected sale value, close to a trade-in offer.
depreciation_bands <- data.frame(
  band = c("slower", "typical", "faster"),
  d1 = c(0.192, 0.230, 0.268),
  d = c(0.096, 0.125, 0.154)
)

# AAA Your Driving Costs 2026 brochure: change in yearly depreciation for
# 5,000 miles a year below or above 15,000 ($419 and $484, weighted average).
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

# Argonne National Laboratory, ANL/ESD-21/4 (2021), Eq. 3.13 and Table 3.17:
# repair cost per mile in year i = v * p * a_i * exp(0.00002 * MSRP), in 2019
# dollars. Used from year 6 of the car's age, on top of AAA's figure.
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

# Opportunity cost of cash tied up in a car (judgement, no source).
default_savings_rate <- 0.04
