# Closed-end lease, following Regulation M's disclosure sequence
# (12 CFR 1013.4(f)): adjusted cap cost, depreciation, rent charge, base payment.

# gross_cap_cost: agreed value plus capitalized fees, dollars.
# cap_cost_reduction: cash, net trade-in and rebates applied up front.
# residual_value: lessor's value at lease end, dollars.
# money_factor: as quoted (APR is roughly money_factor * 2400).
# monthly_tax_rate: sales tax on each payment, as a decimal (0 if none).
lease_payment <- function(
  gross_cap_cost,
  cap_cost_reduction,
  residual_value,
  term_months,
  money_factor,
  monthly_tax_rate = 0
) {
  stopifnot(
    term_months >= 1,
    term_months == round(term_months),
    money_factor >= 0,
    monthly_tax_rate >= 0,
    residual_value >= 0
  )
  n <- term_months
  adjusted_cap_cost <- gross_cap_cost - cap_cost_reduction
  if (adjusted_cap_cost < residual_value) {
    stop(
      "lease_payment: the residual is above the adjusted cap cost, so depreciation would be negative"
    )
  }
  depreciation <- adjusted_cap_cost - residual_value
  # Rent is charged on (adjusted cap cost + residual), about twice the average
  # balance, which is where the 2400 in the money factor conversion comes from.
  rent_charge <- round_cents(
    (adjusted_cap_cost + residual_value) * money_factor * n
  )
  base_monthly_payment <- round_cents((depreciation + rent_charge) / n)
  monthly_tax <- round_cents(base_monthly_payment * monthly_tax_rate)

  list(
    cap_cost_reduction = cap_cost_reduction,
    adjusted_cap_cost = adjusted_cap_cost,
    depreciation_and_amortized = depreciation,
    average_monthly_rent_charge = round_cents(
      (adjusted_cap_cost + residual_value) * money_factor
    ),
    rent_charge = rent_charge,
    total_of_base_payments = round_cents(depreciation + rent_charge),
    base_monthly_payment = base_monthly_payment,
    monthly_tax = monthly_tax,
    total_monthly_payment = round_cents(base_monthly_payment + monthly_tax)
  )
}

# Regulation M "total of payments": what is paid over the lease, excluding the
# refundable security deposit and counting the first payment only once.
lease_total_of_payments <- function(
  amount_due_at_signing,
  refundable_security_deposit,
  total_monthly_payment,
  term_months,
  payments_included_in_amount_due_at_signing,
  disposition_fee
) {
  round_cents(
    amount_due_at_signing -
      refundable_security_deposit +
      total_monthly_payment *
        (term_months - payments_included_in_amount_due_at_signing) +
      disposition_fee
  )
}

# Money factor and APR (in percent), by the industry rule APR = MF * 2400.
# Source for the rule: Capital One, "What is a lease money factor?"
# (https://www.capitalone.com/cars/learn/managing-your-money-wisely/what-is-the-lease-money-factor/1700).
# It is an approximation, as the Federal Reserve cautions.
money_factor_to_apr <- function(money_factor) round(money_factor * 2400, 6)
apr_to_money_factor <- function(apr_percent) round(apr_percent / 2400, 8)
