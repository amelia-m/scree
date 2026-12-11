# Total cost of owning or leasing a car over a holding period, and the
# per-month and per-mile figures that put options side by side.
#
# Every total is "money out minus money back": what is paid up front and
# along the way, plus what is still owed at the end, minus what the car is
# worth when sold. Amounts are not adjusted for inflation: gas rises by its
# growth rate; electricity, maintenance (AAA 2026) and insurance are held at
# today's prices unless the caller passes rising values.
#
# Opportunity cost: money paid toward the car (cash up front, loan or lease
# payments) could otherwise have earned savings_rate, compounded monthly,
# until the end of the holding period. Counting it only on cash up front
# would make a loan look cheaper than cash even when its rate is above the
# savings rate. Running costs are left
# out of this, since they are the same however the car is paid for.

# Interest forgone, at the end of `months`, on amounts paid at the given month
# offsets (0 = at the start).
forgone_interest <- function(amounts, paid_at_month, months, savings_rate) {
  growth <- (1 + savings_rate / 12)^(months - paid_at_month) - 1
  round_cents(sum(amounts * growth))
}

# Running costs by year of ownership, each a scalar or one value per year:
# registration (Nebraska yearly bill), fuel, maintenance, insurance.
yearly_costs <- function(
  years,
  registration = 0,
  fuel = 0,
  maintenance = 0,
  insurance = 0
) {
  stretch <- function(x, name) {
    if (length(x) == 1) {
      return(rep(x, years))
    }
    if (length(x) != years) {
      stop(sprintf(
        "yearly_costs: %s has %d values for %d years",
        name,
        length(x),
        years
      ))
    }
    x
  }
  out <- data.frame(
    year = seq_len(years),
    registration = stretch(registration, "registration"),
    fuel = stretch(fuel, "fuel"),
    maintenance = stretch(maintenance, "maintenance"),
    insurance = stretch(insurance, "insurance")
  )
  out$total <- round_cents(
    out$registration + out$fuel + out$maintenance + out$insurance
  )
  out
}

# Buying, with cash or a loan, and selling after holding_years.
# purchase_price: the car's price after any rebate assigned at sale.
# upfront_fees: sales tax and one-time fees, paid in cash at purchase.
# resale_value: expected sale value at the end, after any mileage adjustment.
# loan: NULL for cash, or list(down_payment, apr, term_months).
# A trade-in is money out like cash: count its equity in the down payment
# (or, for cash, it is part of the price paid); sales tax on the net price is
# worked out with ne_sales_tax() and passed in upfront_fees.
# running: a data frame from yearly_costs() covering the holding period.
total_cost_buy <- function(
  purchase_price,
  upfront_fees,
  resale_value,
  holding_years,
  miles_per_year,
  running,
  loan = NULL,
  savings_rate = default_savings_rate
) {
  stopifnot(holding_years >= 1, nrow(running) == holding_years)
  if (resale_value < 0) {
    stop("total_cost_buy: resale_value is negative; use dep_resale_value()")
  }
  months <- 12 * holding_years
  if (is.null(loan)) {
    upfront_cash <- purchase_price + upfront_fees
    payments <- 0
    payoff <- 0
    payment_flow <- numeric(0)
  } else {
    financed <- purchase_price - loan$down_payment
    if (financed <= 0) {
      stop("total_cost_buy: the down payment covers the price; use loan = NULL")
    }
    s <- loan_schedule(financed, loan$apr, loan$term_months)
    paid_months <- min(months, loan$term_months)
    payments <- if (paid_months == loan$term_months) {
      s$total_of_payments
    } else {
      round_cents(s$payment * paid_months)
    }
    payoff <- loan_balance_after(s, paid_months)
    upfront_cash <- loan$down_payment + upfront_fees
    # Loan payments fall at the end of each month.
    payment_flow <- rep(s$payment, paid_months)
    if (paid_months == loan$term_months) {
      payment_flow[paid_months] <- s$final_payment
    }
  }
  opportunity <- forgone_interest(
    c(upfront_cash, payment_flow),
    c(0, seq_along(payment_flow)),
    months,
    savings_rate
  )
  running_total <- round_cents(sum(running$total))
  total <- round_cents(
    upfront_cash +
      payments +
      payoff +
      running_total +
      opportunity -
      resale_value
  )
  list(
    upfront_cash = upfront_cash,
    loan_payments = payments,
    loan_payoff_at_sale = payoff,
    running_costs = running_total,
    opportunity_cost = opportunity,
    resale_value = resale_value,
    total_cost = total,
    per_month = total / months,
    per_mile = total / (miles_per_year * holding_years),
    underwater_at_sale = payoff > resale_value
  )
}

# Leasing for the full term and returning the car.
# lease: a result of lease_payment(). Its cap cost reduction is made up of
# cash_down, trade_in_equity and manufacturer_lease_cash (plus any other
# rebates); cash and trade-in equity are money out, manufacturer cash is not.
# upfront_fees: fees paid at signing outside the payments; the taxable ones
# are also given as taxable_signing_fees.
# signing_tax_rate: Nebraska taxes down payments, initial payments and other
# taxable charges on a lease (research/2026-12-01-nebraska-taxes-fees.md);
# pass the state plus local rate. Whether trade-in equity and manufacturer
# lease cash are taxed is open with the Department of Revenue; both are taxed
# by default, each behind a switch. That default is the plan's recommendation
# (open thread N5), not yet confirmed by Amelia.
# The first payment is counted with the others, not in the up-front cash.
# running: yearly_costs() for ceiling(term_months / 12) years; a final partial
# year counts in proportion (a 39-month lease counts 3 months of year 4).
total_cost_lease <- function(
  lease,
  term_months,
  cash_down,
  upfront_fees,
  disposition_fee,
  miles_per_year,
  running,
  mileage_allowance_per_year = NULL,
  overage_per_mile = 0,
  savings_rate = default_savings_rate,
  trade_in_equity = 0,
  manufacturer_lease_cash = 0,
  signing_tax_rate = 0,
  taxable_signing_fees = 0,
  tax_trade_in_equity = TRUE,
  tax_manufacturer_cash = TRUE
) {
  holding_years <- term_months / 12
  if (nrow(running) != ceiling(holding_years)) {
    stop(sprintf(
      "total_cost_lease: running covers %d years; a %d-month lease needs %d",
      nrow(running),
      term_months,
      ceiling(holding_years)
    ))
  }
  if (trade_in_equity < 0) {
    stop(paste(
      "total_cost_lease: trade_in_equity is negative; add negative equity",
      "to the lease's cap cost instead"
    ))
  }
  parts <- cash_down + trade_in_equity + manufacturer_lease_cash
  if (parts > lease$cap_cost_reduction + 0.005) {
    stop(sprintf(
      "total_cost_lease: cash, trade-in and manufacturer cash (%.2f) are more than the lease's cap cost reduction %.2f",
      parts,
      lease$cap_cost_reduction
    ))
  }
  signing_tax <- round_cents(
    (cash_down +
      taxable_signing_fees +
      (if (tax_trade_in_equity) trade_in_equity else 0) +
      (if (tax_manufacturer_cash) manufacturer_lease_cash else 0)) *
      signing_tax_rate
  )
  upfront_cash <- cash_down + trade_in_equity + upfront_fees + signing_tax
  payments <- round_cents(lease$total_monthly_payment * term_months)
  overage <- if (is.null(mileage_allowance_per_year)) {
    0
  } else {
    round_cents(
      max(0, (miles_per_year - mileage_allowance_per_year) * holding_years) *
        overage_per_mile
    )
  }
  # Lease payments fall at the start of each month (the first at signing).
  opportunity <- forgone_interest(
    c(upfront_cash, rep(lease$total_monthly_payment, term_months)),
    c(0, seq_len(term_months) - 1),
    term_months,
    savings_rate
  )
  year_share <- pmin(1, holding_years - (seq_len(nrow(running)) - 1))
  running_total <- round_cents(sum(running$total * year_share))
  total <- round_cents(
    upfront_cash +
      payments +
      disposition_fee +
      overage +
      running_total +
      opportunity
  )
  list(
    upfront_cash = upfront_cash,
    signing_tax = signing_tax,
    lease_payments = payments,
    end_charges = round_cents(disposition_fee + overage),
    running_costs = running_total,
    opportunity_cost = opportunity,
    total_cost = total,
    per_month = total / term_months,
    per_mile = total / (miles_per_year * holding_years)
  )
}
