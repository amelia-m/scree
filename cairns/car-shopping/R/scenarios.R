# Rate scenarios: conservative, typical and generous APRs and money factors.

# Typical is the tier's Experian average; conservative and generous are
# halfway to the next-worse and next-better tier. At the best and worst tiers,
# where one neighbour is missing, the available half-gap is mirrored.
# Returns APRs in percent.
loan_rate_scenarios <- function(
  tier,
  car = c("new", "used"),
  tiers = experian_tiers
) {
  car <- match.arg(car)
  if (length(tier) != 1) {
    stop(sprintf(
      "loan_rate_scenarios: give one tier at a time, not %d",
      length(tier)
    ))
  }
  i <- match(tier, tiers$tier)
  if (is.na(i)) {
    stop(sprintf(
      "loan_rate_scenarios: unknown tier '%s'; one of %s",
      tier,
      paste(tiers$tier, collapse = ", ")
    ))
  }
  apr <- tiers[[paste0(car, "_apr")]]
  own <- apr[i]
  half_worse <- if (i < length(apr)) (apr[i + 1] - own) / 2 else NA
  half_better <- if (i > 1) (own - apr[i - 1]) / 2 else NA
  if (is.na(half_worse)) {
    half_worse <- half_better
  }
  if (is.na(half_better)) {
    half_better <- half_worse
  }
  c(
    conservative = own + half_worse,
    typical = own,
    generous = own - half_better
  )
}

# Lease money factors from loan APR scenarios (percent), by APR / 2400.
# A quoted money factor or APR replaces these.
money_factor_scenarios <- function(apr_percent) {
  apr_to_money_factor(apr_percent)
}
