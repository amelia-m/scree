# compare_car() and the link encoding behind the trial app.

test_that("compare_car matches the worked example script's typical rows", {
  # Same car through a second code path: examples/compare-example.R prints
  # cash 33,082.81, loan (10% down, 60 months, 6.15%) 34,541.91 and the lease
  # ($2,000 down, $18,500 residual) 35,100.24 for the typical case.
  cash <- compare_car(example_car, example_shared)
  expect_equal(cash$total, 33082.81)
  loan <- compare_car(
    modifyList(example_car, list(method = "loan")),
    example_shared
  )
  expect_equal(loan$total, 34541.91)
  expect_equal(loan$rate, "APR 6.15%")
  lease <- compare_car(
    modifyList(example_car, list(method = "lease")),
    example_shared
  )
  expect_equal(lease$total, 35100.24)
})

test_that("an EV's running costs differ from the gas car's by fuel and the EV fee", {
  # EV: 12,000 x 30 kWh/100 mi x $0.13 = $468 a year, plus the $150 yearly
  # alternative fuel fee. Gas: 400 gallons at $3.19 rising 2% a year =
  # 1,276.00 + 1,301.52 + 1,327.55 = $3,905.07. Difference over 3 years:
  # 1,404 + 450 - 3,905.07 = -2,051.07.
  gas <- compare_car(example_car, example_shared)
  ev <- compare_car(
    modifyList(example_car, list(powertrain = "ev")),
    example_shared
  )
  expect_equal(ev$running - gas$running, -2051.07)
})

test_that("a used car borrows at the used rate and cannot be leased", {
  used <- modifyList(
    example_car,
    list(
      condition = "used",
      age = 3,
      price = 21000,
      method = "loan",
      down = 2000
    )
  )
  # Prime used APR, Experian Q2 2026: 8.81%.
  expect_equal(compare_car(used, example_shared)$rate, "APR 8.81%")
  expect_error(
    compare_car(modifyList(used, list(method = "lease")), example_shared),
    "leases of used cars"
  )
})

test_that("the range spans every scenario and band and contains the typical total", {
  r <- compare_car_range(example_car, example_shared)
  typical <- compare_car(example_car, example_shared)$total
  expect_lte(r[["low"]], typical)
  expect_gte(r[["high"]], typical)
  # Cash has no rate, so its range is the depreciation bands alone.
  expect_equal(
    r[["low"]],
    compare_car(example_car, example_shared, band = "slower")$total
  )
  expect_equal(
    r[["high"]],
    compare_car(example_car, example_shared, band = "faster")$total
  )
})

link_defaults <- list(
  yrs = 3,
  mi = 12000,
  c1n = "Car A",
  c1on = TRUE,
  c1dn = 3200
)

test_that("a link holds only the changed values and restores them", {
  expect_equal(link_encode(link_defaults, link_defaults), "#v=1")
  values <- modifyList(link_defaults, list(mi = 15000, c1on = FALSE))
  h <- link_encode(values, link_defaults)
  expect_equal(h, "#v=1&mi=15000&c1on=0")
  expect_equal(link_decode(h, link_defaults), values)
})

test_that("a zero, text with & or spaces, and a long number survive the link", {
  # A filter that treats 0 or "" as missing would drop the zero down payment.
  values <- modifyList(
    link_defaults,
    list(c1dn = 0, c1n = "Ford & Co 2027", mi = 12345.5)
  )
  expect_equal(
    link_decode(link_encode(values, link_defaults), link_defaults),
    values
  )
})

test_that("a bad or newer link opens with the defaults instead of failing", {
  expect_equal(link_decode("", link_defaults), link_defaults)
  expect_equal(link_decode("#v=2&mi=99", link_defaults), link_defaults)
  expect_equal(link_decode("#mi=99", link_defaults), link_defaults)
  # Unknown keys and values of the wrong type are skipped; good ones still apply.
  got <- link_decode("#v=1&zz=5&yrs=abc&mi=9000&c1on=maybe", link_defaults)
  expect_equal(got, modifyList(link_defaults, list(mi = 9000)))
})

# Regression tests for the 2026-12-09 review of the trial app.

test_that("a link value outside a select's choices keeps the default", {
  # Before: tier=excellent or a 50-month term was applied and blanked the
  # select, so the cars showed errors instead of the defaults.
  d <- list(tier = "prime", c1tm = 60, mi = 12000)
  ch <- list(tier = c("prime", "near_prime"), c1tm = c(36, 48, 60, 72, 84))
  got <- link_decode("#v=1&tier=excellent&c1tm=50&mi=9000", d, ch)
  expect_equal(got, list(tier = "prime", c1tm = 60, mi = 9000))
  # A value in the set still applies.
  expect_equal(
    link_decode("#v=1&tier=near_prime&c1tm=72", d, ch),
    list(tier = "near_prime", c1tm = 72, mi = 12000)
  )
})

test_that("a down payment that covers the price says to choose cash", {
  # Before: loan_schedule() stopped with "principal > 0 is not TRUE".
  car <- modifyList(example_car, list(method = "loan", down = 32000))
  expect_error(compare_car(car, example_shared), "choose cash")
})

test_that("wheel tax, salvage and exemption change the registration as expected", {
  # $32,000 new car, 3 years: base tax $540 (the $32,000 to $33,999 band).
  base <- compare_car(example_car, example_shared)
  # Lincoln's $74 a year adds $222 over 3 years.
  wheel <- compare_car(
    example_car,
    modifyList(example_shared, list(wheel_tax = 74))
  )
  expect_equal(wheel$running - base$running, 222)
  # Salvage cuts the tax 25%: 540 x (1.00 + 0.90 + 0.80) x 0.25 = $364.50.
  salvage <- compare_car(
    modifyList(example_car, list(salvage = TRUE)),
    example_shared
  )
  expect_equal(base$running - salvage$running, 364.50)
  # Exempt removes the tax and the fee, and keeps the registration and fund
  # fees: tax 540 x 2.70 = 1,458.00, plus this MSRP's $20 yearly motor
  # vehicle fee (60-3,190) x 3 = $60; together $1,518.00.
  exempt <- compare_car(
    modifyList(example_car, list(exempt = TRUE)),
    example_shared
  )
  expect_equal(base$running - exempt$running, 1518)
})

test_that("every listed city wheel tax has a status and a source", {
  expect_true(all(
    ne_wheel_tax_cities$status %in% c("confirmed", "unconfirmed")
  ))
  expect_true(all(nzchar(ne_wheel_tax_cities$source)))
  expect_equal(
    ne_wheel_tax_cities$amount[ne_wheel_tax_cities$city == "Lincoln"],
    ne_wheel_tax_lincoln
  )
})

test_that("the city choice sets both the wheel tax and the local sales tax", {
  # Lincoln from the table; "none" pays no wheel tax and the rate entered;
  # "other" takes both as entered; an unlisted city is refused by name.
  expect_equal(
    ne_city_local_costs("Lincoln", 99, 0.01),
    list(wheel_tax = 74, local_rate = 0.0175)
  )
  expect_equal(
    ne_city_local_costs("none", 99, 0.01),
    list(wheel_tax = 0, local_rate = 0.01)
  )
  expect_equal(
    ne_city_local_costs("other", 99, 0.01),
    list(wheel_tax = 99, local_rate = 0.01)
  )
  expect_error(ne_city_local_costs("Kearney", 0, 0), "Kearney")
})
