# Maintenance, repairs and tires by year of ownership.
# Default (Amelia, 2026-12-06): AAA 2026 cents per mile by category for every
# year, plus Argonne's repair-by-age term from the car's sixth year on,
# brought from 2019 dollars by the CPI ratio in settings.R.
# EVs and hybrids get the same AAA base as a gas car in every year: the AAA
# 2026 categories in settings.R have no EV or hybrid category. Powertrain only
# changes Argonne's repair term, so it makes no difference before that term
# starts (the car's sixth year by default, `repair_from_age`, counted from when
# the car was new, not from the start of ownership).

# Argonne's age coefficient a_i for a car in its year `age` (1 = first year).
# The report, as quoted in research/2026-12-02-gap-research.md, prints 0 in
# years 1 and 2, 0.00333 in 3, 0.010 in 4, 0.0167 in 5,
# "then increases by 0.00333 for each subsequent year (e.g. 0.020 in year 6)".
# Adding 0.00333 to 0.0167 gives 0.02003, not the printed 0.020; every value
# quoted in the gap research for years 3 to 6 is a multiple of 1/300 (1, 3,
# 5, 6 three-hundredths), so this uses the
# exact form: 1/300 in year 3, 3/300 in year 4, age/300 from year 5
# (interpretation, 2026-12-06). The report defines it to year 15; later years
# keep the year 15 value.
argonne_age_coefficient <- function(age) {
  age <- pmin(age, 15)
  ifelse(age <= 2, 0, ifelse(age == 3, 1, ifelse(age == 4, 3, age)) / 300)
}

# Argonne repair cost per mile in 2019 dollars.
argonne_repair_per_mile <- function(
  age,
  msrp_when_new,
  vehicle_type = c("car", "suv", "pickup"),
  powertrain = c("gas", "hybrid", "phev", "ev")
) {
  vehicle_type <- match.arg(vehicle_type)
  powertrain <- match.arg(powertrain)
  unname(argonne_vehicle_type[vehicle_type] * argonne_powertrain[powertrain]) *
    argonne_age_coefficient(age) *
    exp(0.00002 * msrp_when_new)
}

# Yearly maintenance for `years` years of ownership, starting with the car in
# its year `first_age` (1 for a new car; 4 for a car bought at three years old).
# Returns one cost per year, rounded to cents.
maintenance_by_year <- function(
  years,
  miles_per_year,
  msrp_when_new,
  first_age = 1,
  category = "weighted_average",
  vehicle_type = "car",
  powertrain = "gas",
  repair_from_age = 6,
  cpi_ratio = argonne_cpi_ratio
) {
  # Exact names only: match.arg() would quietly expand "p" to "phev".
  if (!vehicle_type %in% names(argonne_vehicle_type)) {
    stop(sprintf(
      "maintenance_by_year: unknown vehicle_type '%s'",
      vehicle_type
    ))
  }
  if (!powertrain %in% names(argonne_powertrain)) {
    stop(sprintf("maintenance_by_year: unknown powertrain '%s'", powertrain))
  }
  if (!category %in% names(aaa_maintenance_cents_per_mile)) {
    stop(sprintf("maintenance_by_year: unknown category '%s'", category))
  }
  ages <- first_age + seq_len(years) - 1
  base <- aaa_maintenance_cents_per_mile[[category]] / 100 * miles_per_year
  needs_repair_term <- any(ages >= repair_from_age)
  if (needs_repair_term && is.na(cpi_ratio)) {
    stop(paste(
      "maintenance_by_year: the car reaches the repair-by-age years, but",
      "argonne_cpi_ratio is not set; see settings.R"
    ))
  }
  # Argonne's formula is in 2019 dollars throughout, MSRP included: deflate
  # the MSRP to 2019 dollars, then inflate the result once.
  ratio <- if (needs_repair_term) cpi_ratio else 1
  repair <- ifelse(
    ages >= repair_from_age,
    argonne_repair_per_mile(
      ages,
      msrp_when_new / ratio,
      vehicle_type,
      powertrain
    ) *
      miles_per_year *
      ratio,
    0
  )
  round_cents(base + repair)
}
