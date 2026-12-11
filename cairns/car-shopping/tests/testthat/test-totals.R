# Rate scenarios, mileage adjustment, maintenance and totals.
# Expected values are hand derivations, worked independently in
# tests/derivations/expected_totals.py (Python, Decimal, half-up cents) or by hand
# in the comments; they are not produced by this R code.

test_that("rate scenarios sit halfway to the neighbouring Experian tiers", {
  # Prime new: 6.15; next-worse near prime 9.71, next-better super prime 4.41.
  expect_equal(
    loan_rate_scenarios("prime", "new"),
    c(conservative = 7.93, typical = 6.15, generous = 5.28)
  )
})

test_that("rate scenarios mirror the half-gap at the best and worst tiers", {
  # Super prime new: 4.41, prime 6.15, half-gap 0.87 used on both sides.
  expect_equal(
    loan_rate_scenarios("super_prime", "new"),
    c(conservative = 5.28, typical = 4.41, generous = 3.54)
  )
  # Deep subprime used: 21.62, subprime 19.10, half-gap 1.26.
  expect_equal(
    loan_rate_scenarios("deep_subprime", "used"),
    c(conservative = 22.88, typical = 21.62, generous = 20.36)
  )
  expect_error(loan_rate_scenarios("excellent"), "unknown tier 'excellent'")
})

test_that("rate scenarios refuse more than one tier with a clear error", {
  expect_error(
    loan_rate_scenarios(c("prime", "near_prime"), "new"),
    "one tier at a time"
  )
})

test_that("mileage adjustment is linear at AAA's below and above rates", {
  # 5,000 miles over x 3 years x $0.0968 = $1,452 less value.
  expect_equal(dep_mileage_adjustment(20000, 3), 1452)
  # 5,000 miles under x 2 years x $0.0838 = $838 more value (negative).
  expect_equal(dep_mileage_adjustment(10000, 2), -838)
  expect_equal(dep_mileage_adjustment(15000, 5), 0)
})

test_that("Argonne repair per mile follows the year / 300 reading of the report's coefficients", {
  # $30,000 gas car: exp(0.6) = 1.822119. The report's printed coefficients
  # are 5/300 in year 5 and 6/300 (0.020) in year 6; 10/300 in year 10. Gap
  # research worked $0.0304 a mile in year 5 (2019 dollars); year 10 here is
  # $0.060737, which rounds to $0.0607.
  expect_equal(argonne_age_coefficient(c(3, 4, 5, 6)), c(1, 3, 5, 6) / 300)
  expect_equal(argonne_repair_per_mile(5, 30000), 0.030369, tolerance = 1e-6)
  expect_equal(argonne_repair_per_mile(6, 30000), 0.036442, tolerance = 1e-6)
  expect_equal(argonne_repair_per_mile(10, 30000), 0.060737, tolerance = 1e-6)
  expect_equal(argonne_repair_per_mile(1:2, 30000), c(0, 0))
  # Type and powertrain multipliers: SUV 0.91 x EV 0.67.
  expect_equal(
    argonne_repair_per_mile(6, 30000, "suv", "ev"),
    0.036442 * 0.91 * 0.67,
    tolerance = 1e-6
  )
})

test_that("maintenance adds the repair term only from year 6", {
  # AAA weighted 11.73 cents x 12,000 = $1,407.60; year 6 adds
  # 0.020 x 1.822119 x 12,000 = $437.31 at a CPI ratio of 1.
  m <- maintenance_by_year(
    years = 6,
    miles_per_year = 12000,
    msrp_when_new = 30000,
    cpi_ratio = 1
  )
  expect_equal(m, c(rep(1407.60, 5), 1844.91))
})

test_that("maintenance stops with a clear message while the CPI ratio is unset", {
  expect_error(
    maintenance_by_year(6, 12000, 30000, cpi_ratio = NA),
    "argonne_cpi_ratio is not set"
  )
  # Holding periods that never reach year 6 do not need it.
  expect_equal(
    maintenance_by_year(5, 12000, 30000, cpi_ratio = NA),
    rep(1407.60, 5)
  )
})

test_that("a cash purchase totals cash out plus forgone interest minus resale", {
  # $30,000 + $2,000 fees up front; 3 years at $2,000 a year; resale $18,000;
  # 4% savings compounded monthly: 32,000 x ((1 + 0.04/12)^36 - 1) =
  # $4,072.70; total $24,072.70.
  r <- total_cost_buy(
    purchase_price = 30000,
    upfront_fees = 2000,
    resale_value = 18000,
    holding_years = 3,
    miles_per_year = 12000,
    running = yearly_costs(3, fuel = 1500, insurance = 500),
    savings_rate = 0.04
  )
  expect_equal(r$opportunity_cost, 4072.70)
  expect_equal(r$total_cost, 24072.70)
  expect_equal(r$per_month, 24072.70 / 36)
  expect_equal(r$per_mile, 24072.70 / 36000)
  expect_false(r$underwater_at_sale)
})

test_that("a loan purchase sold early adds payments made and the payoff", {
  # $25,000 financed at 6% for 60 months: $483.32 a month; 36 payments
  # $17,399.52; balance after 36 months $10,905.10. Up front $5,000 down +
  # $2,000 fees. Forgone interest at 4% monthly on the up-front cash and
  # each payment to month 36: $1,945.30. Total $25,249.92.
  r <- total_cost_buy(
    purchase_price = 30000,
    upfront_fees = 2000,
    resale_value = 18000,
    holding_years = 3,
    miles_per_year = 12000,
    running = yearly_costs(3, fuel = 2000),
    loan = list(down_payment = 5000, apr = 0.06, term_months = 60),
    savings_rate = 0.04
  )
  expect_equal(r$loan_payments, 17399.52)
  expect_equal(r$loan_payoff_at_sale, 10905.10)
  expect_equal(r$opportunity_cost, 1945.30)
  expect_equal(r$total_cost, 25249.92)
  expect_false(r$underwater_at_sale)
})

test_that("a long loan with almost nothing down can be underwater at sale", {
  # $29,999 financed at 9% for 72 months; owed about $21,730 after 2 years,
  # against a $20,000 resale value.
  r <- total_cost_buy(
    purchase_price = 30000,
    upfront_fees = 0,
    resale_value = 20000,
    holding_years = 2,
    miles_per_year = 12000,
    running = yearly_costs(2),
    loan = list(down_payment = 1, apr = 0.09, term_months = 72),
    savings_rate = 0
  )
  expect_true(r$underwater_at_sale)
})

test_that("0% financing beats a $3,000 rebate at 6% on this example", {
  # Nebraska tax at 7% (5.5% state + 1.5% Omaha). A: $30,000 at 0%, tax
  # $2,100, payments $30,000. B: rebate assigned at sale, $27,000 at 6%,
  # tax $1,890, payments $31,319.10 (59 x $521.99 + $521.69). Kept 5 years,
  # resale $15,000, no running costs or savings rate.
  tax_a <- ne_sales_tax(30000, 0.055, 0.015)$total_sales_tax
  tax_b <- ne_sales_tax(
    30000,
    0.055,
    0.015,
    manufacturer_rebate = 3000,
    rebate_assigned_to_dealer_at_sale = TRUE
  )$total_sales_tax
  expect_equal(c(tax_a, tax_b), c(2100, 1890))
  a <- total_cost_buy(
    30000,
    tax_a,
    15000,
    5,
    12000,
    yearly_costs(5),
    loan = list(down_payment = 0, apr = 0, term_months = 60),
    savings_rate = 0
  )
  b <- total_cost_buy(
    27000,
    tax_b,
    15000,
    5,
    12000,
    yearly_costs(5),
    loan = list(down_payment = 0, apr = 0.06, term_months = 60),
    savings_rate = 0
  )
  expect_equal(a$total_cost, 17100.00)
  expect_equal(b$total_cost, 18209.10)
  expect_lt(a$total_cost, b$total_cost)
})

test_that("the Fed sample lease totals to Regulation M's total of payments", {
  # Published form: $3,500 cap cost reduction, $135 other amounts due at
  # signing (4,241.94 - 3,500 - 256.94 first payment - 350 deposit), 48
  # payments of $256.94, $400 disposition fee: total of payments $16,368.12.
  lease <- list(total_monthly_payment = 256.94, cap_cost_reduction = 3500)
  r <- total_cost_lease(
    lease = lease,
    term_months = 48,
    cash_down = 3500,
    upfront_fees = 135,
    disposition_fee = 400,
    miles_per_year = 15000,
    running = yearly_costs(4),
    savings_rate = 0
  )
  expect_equal(r$total_cost, 16368.12)
})

test_that("a lease charges for miles over the allowance only", {
  # 15,000 a year against 12,000 allowed, 3 years, $0.15 a mile = $1,350.
  lease <- list(total_monthly_payment = 300, cap_cost_reduction = 0)
  over <- total_cost_lease(
    lease,
    36,
    0,
    0,
    0,
    15000,
    yearly_costs(3),
    mileage_allowance_per_year = 12000,
    overage_per_mile = 0.15,
    savings_rate = 0
  )
  under <- total_cost_lease(
    lease,
    36,
    0,
    0,
    0,
    10000,
    yearly_costs(3),
    mileage_allowance_per_year = 12000,
    overage_per_mile = 0.15,
    savings_rate = 0
  )
  expect_equal(over$end_charges, 1350)
  expect_equal(under$end_charges, 0)
  expect_equal(over$total_cost, 300 * 36 + 1350)
})

test_that("yearly_costs refuses a vector of the wrong length", {
  expect_error(yearly_costs(3, fuel = c(1, 2)), "fuel has 2 values for 3 years")
})

test_that("a loan costs more than cash above the savings rate and less below it (bug 2026-12-06: payments carried no forgone interest)", {
  args <- list(
    purchase_price = 30000,
    upfront_fees = 0,
    resale_value = 18000,
    holding_years = 3,
    miles_per_year = 12000,
    running = yearly_costs(3),
    savings_rate = 0.04
  )
  cash <- do.call(total_cost_buy, args)$total_cost
  loan_at <- function(apr) {
    do.call(
      total_cost_buy,
      c(
        args,
        list(loan = list(down_payment = 3000, apr = apr, term_months = 60))
      )
    )$total_cost
  }
  # Regression test for the 2026-12-06 finding: payments carried no forgone
  # interest, so a 5.28% loan came out cheaper than cash at 4% savings.
  expect_gt(loan_at(0.0528), cash)
  expect_lt(loan_at(0.02), cash)
})

# Regression tests for the 2026-12-06 review of 3047560.

test_that("resale never goes below zero, and totals refuse a negative one", {
  # $20,000 car, faster band, 8 years at 30,000 miles: curve value about
  # $4,550, mileage adjustment 15,000 x 8 x $0.0968 = $11,616.
  expect_equal(dep_resale_value(20000, 0.268, 0.154, 8, 30000, 8), 0)
  expect_error(
    total_cost_buy(20000, 0, -1, 1, 12000, yearly_costs(1)),
    "resale_value is negative"
  )
})

test_that("the repair term deflates MSRP to 2019 dollars before inflating once", {
  # CPI ratio 1.2: 0.020 x exp(0.00002 x 30,000 / 1.2) x 12,000 x 1.2
  # = 288 x exp(0.5) = $474.83, plus AAA's $1,407.60 = $1,882.43.
  m <- maintenance_by_year(6, 12000, 30000, cpi_ratio = 1.2)
  expect_equal(m[6], 1882.43)
})

test_that("a 39-month lease counts 3 months of the fourth year's running costs", {
  lease <- list(total_monthly_payment = 300, cap_cost_reduction = 0)
  r <- total_cost_lease(
    lease,
    39,
    0,
    0,
    0,
    12000,
    yearly_costs(4, insurance = 1200),
    savings_rate = 0
  )
  # 39 x $300 = $11,700, plus 3.25 years x $1,200 = $3,900.
  expect_equal(r$running_costs, 3900)
  expect_equal(r$total_cost, 15600)
  # Per mile over 3.25 years of 12,000 miles: $15,600 / 39,000 = $0.40.
  expect_equal(r$per_mile, 0.40)
  expect_equal(r$per_month, 15600 / 39)
  expect_error(
    total_cost_lease(lease, 39, 0, 0, 0, 12000, yearly_costs(3)),
    "needs 4"
  )
})

test_that("a lease's cash down cannot exceed its cap cost reduction", {
  lp <- lease_payment(30000, 2000, 18000, 36, 0.0025)
  expect_error(
    total_cost_lease(lp, 36, 4000, 0, 0, 12000, yearly_costs(3)),
    "more than the lease's cap cost reduction"
  )
})

# Regression tests for the 2026-12-09 repository review.

test_that("lease payments earn forgone interest from the start of each month", {
  # $300 x 36 plus $2,000 cash down, 4% savings: start-of-month timing gives
  # $947.19 (end of month would give $909.01). Total $13,747.19.
  lp <- list(total_monthly_payment = 300, cap_cost_reduction = 2000)
  r <- total_cost_lease(lp, 36, 2000, 0, 0, 12000, yearly_costs(3))
  expect_equal(r$opportunity_cost, 947.19)
  expect_equal(r$total_cost, 13747.19)
})

test_that("a lease taxes cash down and taxable fees at signing", {
  # ($2,000 + $300 doc fee) x 7% = $161.00, added to the up-front cash.
  lp <- list(total_monthly_payment = 300, cap_cost_reduction = 2000)
  r <- total_cost_lease(
    lp,
    36,
    2000,
    300,
    0,
    12000,
    yearly_costs(3),
    savings_rate = 0,
    signing_tax_rate = 0.07,
    taxable_signing_fees = 300
  )
  expect_equal(r$signing_tax, 161.00)
  expect_equal(r$upfront_cash, 2461.00)
  expect_equal(r$total_cost, 2461.00 + 10800)
})

test_that("trade-in equity and manufacturer cash are taxed on a lease unless switched off", {
  # Cap cost reduction $5,000: $1,000 cash, $2,500 trade-in, $1,500 maker cash.
  lp <- list(total_monthly_payment = 300, cap_cost_reduction = 5000)
  tax <- function(...) {
    total_cost_lease(
      lp,
      36,
      1000,
      0,
      0,
      12000,
      yearly_costs(3),
      savings_rate = 0,
      trade_in_equity = 2500,
      manufacturer_lease_cash = 1500,
      signing_tax_rate = 0.07,
      ...
    )
  }
  expect_equal(tax()$signing_tax, 350.00)
  expect_equal(tax(tax_trade_in_equity = FALSE)$signing_tax, 175.00)
  expect_equal(tax(tax_manufacturer_cash = FALSE)$signing_tax, 245.00)
  # Manufacturer cash is not money out; trade-in equity is.
  expect_equal(tax()$upfront_cash, 1000 + 2500 + 350)
  expect_error(
    total_cost_lease(
      lp,
      36,
      4000,
      0,
      0,
      12000,
      yearly_costs(3),
      trade_in_equity = 2000
    ),
    "more than the lease's cap cost reduction"
  )
})

test_that("resale and sales tax work element by element on vectors", {
  v <- dep_resale_value(c(30000, 20000), 0.230, 0.125, 3, 12000, 0)
  expect_equal(v[2], dep_resale_value(20000, 0.230, 0.125, 3, 12000, 0))
  expect_equal(v[1], dep_resale_value(30000, 0.230, 0.125, 3, 12000, 0))
  t <- ne_sales_tax(c(30000, 20000), 0.055, 0.015)$total_sales_tax
  expect_equal(t, c(2100, 1400))
})

test_that("dep_value returns one value per depreciation band", {
  # Regression: rates as vectors with a scalar price and age returned one value.
  v <- dep_value(30000, c(0.192, 0.230), c(0.096, 0.125), 3)
  expect_equal(
    v,
    c(dep_value(30000, 0.192, 0.096, 3), dep_value(30000, 0.230, 0.125, 3))
  )
})

test_that("a lease refuses negative trade-in equity", {
  lp <- list(total_monthly_payment = 300, cap_cost_reduction = 2000)
  expect_error(
    total_cost_lease(
      lp,
      36,
      2000,
      0,
      0,
      12000,
      yearly_costs(3),
      trade_in_equity = -3000
    ),
    "trade_in_equity is negative"
  )
})

test_that("loan_schedule refuses an APR given in percent", {
  expect_error(loan_schedule(25000, 6.15, 60), "looks like a percent")
})

test_that("loan_schedule warns on an APR above 50%, a likely small percent", {
  expect_warning(loan_schedule(25000, 0.9, 60), "percent")
  expect_no_warning(loan_schedule(25000, 0.25, 60))
})

test_that("a loan paid off before the sale has no payoff", {
  # $25,000 at 6% for 60 months: total of payments $28,999.23.
  r <- total_cost_buy(
    30000,
    0,
    10000,
    6,
    12000,
    yearly_costs(6),
    loan = list(down_payment = 5000, apr = 0.06, term_months = 60),
    savings_rate = 0
  )
  expect_equal(r$loan_payments, 28999.23)
  expect_equal(r$loan_payoff_at_sale, 0)
  expect_equal(r$total_cost, 5000 + 28999.23 - 10000)
  expect_error(
    total_cost_buy(
      30000,
      0,
      10000,
      3,
      12000,
      yearly_costs(3),
      loan = list(down_payment = 30000, apr = 0.06, term_months = 60)
    ),
    "use loan = NULL"
  )
})

test_that("a loan paid off before the sale earns forgone interest to the sale", {
  # The loan above at 4% savings, kept 6 years: down $5,000 at month 0,
  # payments at the end of months 1 to 60 (the last one the final payment),
  # then nothing to month 72. Forgone interest $5,703.64 (expected_totals.py,
  # "short loan opp"); total 5,000 + 28,999.23 + 5,703.64 - 10,000.
  r <- total_cost_buy(
    30000,
    0,
    10000,
    6,
    12000,
    yearly_costs(6),
    loan = list(down_payment = 5000, apr = 0.06, term_months = 60),
    savings_rate = 0.04
  )
  expect_equal(r$opportunity_cost, 5703.64)
  expect_equal(r$total_cost, 29702.87)
})

test_that("a one-year holding period works for cash and a 60-month loan", {
  # Derived in expected_totals.py ("one-year cash", "one-year loan"), 4%
  # savings compounded monthly to month 12, resale $24,000, running $2,000.
  cash <- total_cost_buy(
    purchase_price = 30000,
    upfront_fees = 2000,
    resale_value = 24000,
    holding_years = 1,
    miles_per_year = 12000,
    running = yearly_costs(1, fuel = 1500, insurance = 500),
    savings_rate = 0.04
  )
  expect_equal(cash$opportunity_cost, 1303.73)
  expect_equal(cash$total_cost, 11303.73)
  loan <- total_cost_buy(
    purchase_price = 30000,
    upfront_fees = 2000,
    resale_value = 24000,
    holding_years = 1,
    miles_per_year = 12000,
    running = yearly_costs(1, fuel = 2000),
    loan = list(down_payment = 5000, apr = 0.06, term_months = 60),
    savings_rate = 0.04
  )
  expect_equal(loan$loan_payments, 5799.84)
  expect_equal(loan$loan_payoff_at_sale, 20579.93)
  expect_equal(loan$opportunity_cost, 392.71)
  expect_equal(loan$total_cost, 11772.48)
})

test_that("the default CPI ratio is October 2026 over the 2019 average", {
  # 471.387 / 296.000 = 1.592524. Year 6: 6/300 x exp(0.00002 x 30,000 /
  # 1.592524) x 12,000 x 1.592524 = $557.09, plus AAA's $1,407.60 = $1,964.69.
  expect_equal(argonne_cpi_ratio, 1.592524, tolerance = 1e-6)
  m <- maintenance_by_year(6, 12000, 30000)
  expect_equal(m[6], 1964.69)
})
