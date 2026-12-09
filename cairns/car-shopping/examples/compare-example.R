# Worked example: one made-up car, bought with a loan, bought with cash, or
# leased, over three years, under each rate scenario and depreciation band.
# Run from the cairn folder: Rscript examples/compare-example.R
# Every figure below is an example input, not a recommendation.

options(width = 120)
for (f in list.files("R", pattern = "\\.R$", full.names = TRUE)) {
  source(f)
}

car <- list(
  price = 32000, # negotiated price, also MSRP when new here
  msrp_when_new = 32000,
  powertrain = "gas",
  combined_mpg = 30
)
years <- 3
miles <- 12000
gas_price <- 3.19 # EIA Midwest regular, 2026-11-30 was $3.187
state_rate <- 0.055
local_rate <- 0.015 # Omaha
insurance <- 1345 # NAIC Nebraska average premium, 2024 (hint only)
doc_fee <- 300

tax <- ne_sales_tax(
  car$price,
  state_rate,
  local_rate,
  taxable_dealer_charges = doc_fee
)$total_sales_tax
upfront_fees <- tax + doc_fee

registration <- vapply(
  seq_len(years),
  function(y) {
    ne_yearly_registration(car$msrp_when_new, y, car$powertrain)$total_yearly
  },
  numeric(1)
)
fuel <- gas_cost_by_year(miles, car$combined_mpg, gas_price, 0.02, years)
running <- yearly_costs(
  years,
  registration = registration,
  fuel = fuel$cost_by_year,
  maintenance = maintenance_by_year(years, miles, car$msrp_when_new),
  insurance = insurance
)

rates <- loan_rate_scenarios("prime", "new")
rows <- list()
for (band in depreciation_bands$band) {
  b <- depreciation_bands[depreciation_bands$band == band, ]
  resale <- dep_resale_value(car$price, b$d1, b$d, years, miles, years)
  cash <- total_cost_buy(car$price, upfront_fees, resale, years, miles, running)
  rows[[length(rows) + 1]] <- data.frame(
    option = "cash",
    rate = "-",
    depreciation = band,
    total = cash$total_cost,
    per_month = round(cash$per_month, 2),
    per_mile = round(cash$per_mile, 3)
  )
  for (scenario in names(rates)) {
    loan <- total_cost_buy(
      car$price,
      upfront_fees,
      resale,
      years,
      miles,
      running,
      loan = list(
        down_payment = 3200,
        apr = rates[[scenario]] / 100,
        term_months = 60
      )
    )
    rows[[length(rows) + 1]] <- data.frame(
      option = "loan 60 mo, 10% down",
      rate = sprintf("%s %.2f%%", scenario, rates[[scenario]]),
      depreciation = band,
      total = loan$total_cost,
      per_month = round(loan$per_month, 2),
      per_mile = round(loan$per_mile, 3)
    )
  }
}

# The lease has no depreciation band: the residual comes from a quote.
residual <- 18500 # example quote, about 58% of MSRP
for (scenario in names(rates)) {
  mf <- money_factor_scenarios(rates[[scenario]])
  lp <- lease_payment(
    gross_cap_cost = car$price,
    cap_cost_reduction = 2000,
    residual_value = residual,
    term_months = 36,
    money_factor = mf,
    monthly_tax_rate = state_rate + local_rate
  )
  lease <- total_cost_lease(
    lp,
    36,
    cash_down = 2000,
    upfront_fees = doc_fee,
    disposition_fee = 395,
    miles_per_year = miles,
    running = running,
    mileage_allowance_per_year = 12000,
    overage_per_mile = 0.15,
    signing_tax_rate = state_rate + local_rate,
    taxable_signing_fees = doc_fee
  )
  rows[[length(rows) + 1]] <- data.frame(
    option = "lease 36 mo, $2,000 down",
    rate = sprintf("%s mf %.5f", scenario, mf),
    depreciation = "-",
    total = lease$total_cost,
    per_month = round(lease$per_month, 2),
    per_mile = round(lease$per_mile, 3)
  )
}

out <- do.call(rbind, rows)
out <- out[order(out$total), ]
print(out, row.names = FALSE)
