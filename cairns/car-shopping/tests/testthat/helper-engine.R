# Loads the engine and the language-neutral fixtures for the tests.
# Run from the cairn folder: Rscript tests/run-tests.R

engine_dir <- normalizePath(file.path(testthat::test_path(), "..", "..", "R"))
for (f in sort(list.files(engine_dir, pattern = "\\.R$", full.names = TRUE))) {
  source(f, local = FALSE)
}

fixtures_path <- normalizePath(
  file.path(testthat::test_path(), "..", "..", "fixtures", "fixtures.json")
)

load_fixtures <- function(path = fixtures_path) {
  jsonlite::fromJSON(path, simplifyVector = FALSE)$cases
}

# Inputs each formula group must have; a case missing one fails by name.
required_inputs <- list(
  loan = c("principal", "apr", "term_months"),
  lease = c(
    "gross_cap_cost",
    "cap_cost_reduction",
    "residual_value",
    "term_months",
    "money_factor",
    "monthly_tax_rate"
  ),
  lease_total_of_payments = c(
    "amount_due_at_signing",
    "refundable_security_deposit",
    "total_monthly_payment",
    "term_months",
    "payments_included_in_amount_due_at_signing",
    "disposition_fee"
  ),
  mf_apr = character(0),
  ne_sales_tax = c(
    "vehicle_price",
    "taxable_dealer_charges",
    "trade_in_allowance",
    "trade_in_is_returned_lease",
    "manufacturer_rebate",
    "rebate_assigned_to_dealer_at_sale",
    "state_rate",
    "local_rate"
  ),
  ne_yearly = c(
    "msrp_when_new",
    "registration_year_index",
    "newer_than_current_model_year",
    "powertrain",
    "registration_fee",
    "per_registration_fund_fees"
  ),
  dep_curve = c("price_new", "d1", "d", "ages"),
  dep_fit = c("price_new", "points"),
  fuel = c("powertrain", "miles_per_year")
)

check_case_inputs <- function(case) {
  group <- case$formula_group
  if (!group %in% names(required_inputs)) {
    stop(sprintf("case %s: unknown formula group '%s'", case$id, group))
  }
  missing <- setdiff(required_inputs[[group]], names(case$inputs))
  if (length(missing) > 0) {
    stop(sprintf(
      "case %s: missing input(s) %s",
      case$id,
      paste(missing, collapse = ", ")
    ))
  }
  invisible(TRUE)
}

# Runs one fixture case through the engine and returns outputs named as the
# fixture's expected values.
run_case <- function(case) {
  check_case_inputs(case)
  i <- case$inputs
  switch(
    case$formula_group,
    loan = {
      s <- loan_schedule(i$principal, i$apr, i$term_months)
      out <- s[c(
        "payment",
        "final_payment",
        "total_interest",
        "total_of_payments"
      )]
      for (k in unlist(i$balance_after_months)) {
        out[[paste0("balance_after_", k)]] <- loan_balance_after(s, k)
      }
      out
    },
    lease = lease_payment(
      i$gross_cap_cost,
      i$cap_cost_reduction,
      i$residual_value,
      i$term_months,
      i$money_factor,
      i$monthly_tax_rate
    ),
    lease_total_of_payments = list(
      total_of_payments = lease_total_of_payments(
        i$amount_due_at_signing,
        i$refundable_security_deposit,
        i$total_monthly_payment,
        i$term_months,
        i$payments_included_in_amount_due_at_signing,
        i$disposition_fee
      )
    ),
    mf_apr = {
      out <- list()
      if (!is.null(i$money_factor)) {
        out$apr_percent <- money_factor_to_apr(i$money_factor)
      }
      if (!is.null(i$apr_percent)) {
        out$money_factor <- apr_to_money_factor(i$apr_percent)
      }
      out
    },
    ne_sales_tax = ne_sales_tax(
      vehicle_price = i$vehicle_price,
      state_rate = i$state_rate,
      local_rate = i$local_rate,
      taxable_dealer_charges = i$taxable_dealer_charges,
      trade_in_allowance = i$trade_in_allowance,
      trade_in_is_returned_lease = i$trade_in_is_returned_lease,
      manufacturer_rebate = i$manufacturer_rebate,
      rebate_assigned_to_dealer_at_sale = i$rebate_assigned_to_dealer_at_sale
    ),
    ne_yearly = ne_yearly_registration(
      msrp_when_new = i$msrp_when_new,
      registration_year_index = i$registration_year_index,
      powertrain = i$powertrain,
      newer_than_current_model_year = i$newer_than_current_model_year,
      registration_fee = i$registration_fee,
      per_registration_fund_fees = i$per_registration_fund_fees
    ),
    dep_curve = {
      out <- list()
      for (t in unlist(i$ages)) {
        out[[paste0("value_age_", t)]] <- round_cents(dep_value(
          i$price_new,
          i$d1,
          i$d,
          t
        ))
      }
      if (!is.null(i$purchase_age)) {
        out <- c(
          out,
          dep_used_resale(
            i$price_new,
            i$d1,
            i$d,
            i$purchase_age,
            i$holding_years,
            i$purchase_price
          )
        )
      }
      out
    },
    dep_fit = dep_fit(
      i$price_new,
      vapply(i$points, function(p) p$age, numeric(1)),
      vapply(i$points, function(p) p$price, numeric(1))
    ),
    fuel = run_fuel_case(i)
  )
}

run_fuel_case <- function(i) {
  kwh_price <- function() {
    blended_kwh_price(
      i$home_price_per_kwh,
      if (is.null(i$public_price_per_kwh)) 0 else i$public_price_per_kwh,
      if (is.null(i$public_share)) 0 else i$public_share
    )
  }
  switch(
    i$powertrain,
    gas = {
      mpg <- if (!is.null(i$city_share)) {
        effective_mpg(i$city_share, i$city_mpg, i$highway_mpg)
      } else {
        i$combined_mpg
      }
      if (!is.null(i$years)) {
        r <- gas_cost_by_year(
          i$miles_per_year,
          mpg,
          i$gas_price_per_gallon,
          i$gas_price_growth,
          i$years
        )
        out <- list(gallons = r$gallons, total_cost = r$total_cost)
        for (t in seq_along(r$cost_by_year)) {
          out[[paste0("cost_year_", t)]] <- r$cost_by_year[t]
        }
        out
      } else {
        out <- fuel_cost_gas(i$miles_per_year, mpg, i$gas_price_per_gallon)
        if (!is.null(i$city_share)) {
          out$effective_mpg <- mpg
        }
        out
      }
    },
    ev = {
      k100 <- if (!is.null(i$city_share)) {
        effective_kwh_per_100mi(
          i$city_share,
          i$city_kwh_per_100mi,
          i$highway_kwh_per_100mi
        )
      } else {
        i$kwh_per_100mi
      }
      out <- fuel_cost_ev(i$miles_per_year, k100, kwh_price())
      if (!is.null(i$city_share)) {
        out$effective_kwh_per_100mi <- k100
      }
      out
    },
    phev = fuel_cost_phev(
      i$miles_per_year,
      i$utility_factor,
      i$kwh_per_100mi,
      i$charge_sustaining_mpg,
      i$gas_price_per_gallon,
      kwh_price()
    ),
    stop(sprintf("unknown powertrain '%s'", i$powertrain))
  )
}

tolerance_for <- function(case, name) {
  tol <- case$tolerance[[name]]
  if (is.null(tol)) case$tolerance$default else tol
}

# The trial app's worked example (examples/compare-example.R), shared by the
# app-logic and sweep tests.
example_shared <- list(
  years = 3,
  miles = 12000,
  tier = "prime",
  state_rate = 0.055,
  local_rate = 0.015,
  gas_price = 3.19,
  gas_growth = 0.02,
  elec_price = 0.13,
  savings_rate = default_savings_rate,
  doc_fee = 300,
  disposition_fee = 395,
  overage_per_mile = 0.15,
  wheel_tax = 0
)
example_car <- list(
  condition = "new",
  age = 0,
  price = 32000,
  msrp = 32000,
  powertrain = "gas",
  mpg = 30,
  kwh_per_100mi = 30,
  method = "cash",
  down = 3200,
  term = 60,
  residual_pct = 18500 / 32000,
  allowance = 12000,
  cash_down = 2000,
  insurance = 1345
)
