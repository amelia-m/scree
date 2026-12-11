# Amortized car loan.
#
# Convention (Amelia, 2026-12-05, "keep all four"): interest accrues monthly at
# APR / 12; the regular payment is rounded to cents; each month's interest is
# rounded to cents; payments 1 to n - 1 are equal and the final payment clears
# the balance, absorbing the rounding.

# principal: amount financed, dollars. apr: annual rate as a decimal (0.06).
# term_months: number of monthly payments.
# Returns a list: payment, final_payment, total_interest, total_of_payments,
# and balance, the balance after each month (balance[k + 1] is after month k).
loan_schedule <- function(principal, apr, term_months) {
  stopifnot(
    is.numeric(principal),
    principal > 0,
    is.numeric(apr),
    apr >= 0,
    term_months >= 1,
    term_months == round(term_months)
  )
  n <- term_months
  if (apr > 1) {
    stop(sprintf(
      "loan_schedule: apr is a decimal (0.0615 for 6.15%%); %s looks like a percent",
      format(apr)
    ))
  }
  # A small percent such as 0.9 (meant as 0.9%) passes the check above.
  # A percent typed at 0.5 or below (meant as 0.5% or less) is not caught.
  if (apr > 0.5) {
    warning(sprintf(
      "loan_schedule: apr %s is above 50%%; is it a percent? (0.009 for 0.9%%)",
      format(apr)
    ))
  }
  r <- apr / 12
  payment <- if (r == 0) {
    round_cents(principal / n)
  } else {
    round_cents(principal * r / (1 - (1 + r)^-n))
  }

  balance <- numeric(n + 1)
  balance[1] <- principal
  total_interest <- 0
  for (k in seq_len(n - 1)) {
    interest <- round_cents(balance[k] * r)
    total_interest <- total_interest + interest
    balance[k + 1] <- round_cents(balance[k] - (payment - interest))
  }
  last_interest <- round_cents(balance[n] * r)
  total_interest <- total_interest + last_interest
  final_payment <- round_cents(balance[n] + last_interest)
  balance[n + 1] <- 0
  if (final_payment < 0 || any(balance < 0)) {
    stop(sprintf(
      "loan_schedule: a payment of %.2f rounded to cents overpays $%.2f over %d months; use a shorter term",
      payment,
      principal,
      n
    ))
  }

  list(
    payment = payment,
    final_payment = final_payment,
    total_interest = round_cents(total_interest),
    total_of_payments = round_cents(payment * (n - 1) + final_payment),
    balance = balance
  )
}

# Balance still owed after `months` payments.
loan_balance_after <- function(schedule, months) {
  schedule$balance[months + 1]
}
