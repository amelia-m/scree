# Depreciation curve: a first-year drop d1, then a steady yearly rate d.
#   value(0) = price_new
#   value(t) = price_new * (1 - d1) * (1 - d)^(t - 1), for t >= 1

dep_value <- function(price_new, d1, d, age) {
  stopifnot(all(age >= 0), d1 >= 0, d1 < 1, d >= 0, d < 1)
  # ifelse() takes its length from `age`, so a scalar age with several prices
  # or rates would return only the first; recycle all to the longest first.
  n <- max(length(price_new), length(age), length(d1), length(d))
  price_new <- rep_len(price_new, n)
  age <- rep_len(age, n)
  d1 <- rep_len(d1, n)
  d <- rep_len(d, n)
  ifelse(age == 0, price_new, price_new * (1 - d1) * (1 - d)^(age - 1))
}

# A used car bought at purchase_age and kept holding_years.
# Convention (Amelia, 2026-12-05, "keep all four"): the curve's ratio
# value(sale age) / value(purchase age) is applied to the price actually paid.
dep_used_resale <- function(
  price_new,
  d1,
  d,
  purchase_age,
  holding_years,
  purchase_price
) {
  ratio <- dep_value(price_new, d1, d, purchase_age + holding_years) /
    dep_value(price_new, d1, d, purchase_age)
  resale <- round_cents(purchase_price * ratio)
  list(
    resale_value = resale,
    depreciation_cost = round_cents(purchase_price - resale)
  )
}

# Fit d1 and d to observed prices at ages >= 1, with price new known.
# Convention (Amelia, 2026-12-05, "keep all four"): least squares on
#   log(price / price_new) = log(1 - d1) + (age - 1) * log(1 - d)
# Needs at least two distinct ages.
dep_fit <- function(price_new, ages, prices) {
  stopifnot(
    length(ages) == length(prices),
    all(ages >= 1),
    all(prices > 0)
  )
  if (length(unique(ages)) < 2) {
    stop("dep_fit: needs prices at two or more different ages")
  }
  y <- log(prices / price_new)
  x <- ages - 1
  coefs <- stats::coef(stats::lm(y ~ x))
  fit <- list(d1 = unname(1 - exp(coefs[1])), d = unname(1 - exp(coefs[2])))
  if (fit$d1 < 0 || fit$d1 >= 1 || fit$d < 0 || fit$d >= 1) {
    stop(sprintf(
      "dep_fit: the prices give d1 = %.4f and d = %.4f; both must be from 0 to below 1 (do the prices rise with age?)",
      fit$d1,
      fit$d
    ))
  }
  fit
}

# Mileage adjustment to a resale value, in dollars to subtract: positive when
# the car is driven more than the reference miles a year, negative (value
# kept) when driven less. Linear in miles (Amelia, 2026-12-06), at AAA 2026's
# rates for an average car, not scaled by price.
dep_mileage_adjustment <- function(
  miles_per_year,
  holding_years,
  reference_miles = mileage_reference_miles,
  rate_below = mileage_rate_below,
  rate_above = mileage_rate_above
) {
  extra <- (miles_per_year - reference_miles) * holding_years
  round_cents(ifelse(extra >= 0, extra * rate_above, extra * rate_below))
}

# Expected sale value after holding_years: the curve value at the sale age,
# less the mileage adjustment, never below zero (a heavily driven car is
# worth little, not less than nothing).
dep_resale_value <- function(
  price_new,
  d1,
  d,
  sale_age,
  miles_per_year,
  holding_years
) {
  pmax(
    0,
    round_cents(
      dep_value(price_new, d1, d, sale_age) -
        dep_mileage_adjustment(miles_per_year, holding_years)
    )
  )
}
