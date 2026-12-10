# The one-setting sweep behind the app's "What if one setting changes?" chart.

test_that("the sweep at the current value equals compare_car's total", {
  cars <- list(
    Gas = example_car,
    Loan = modifyList(example_car, list(method = "loan"))
  )
  s <- sweep_totals(cars, example_shared, "years")
  at3 <- s[s$value == 3, ]
  expect_equal(at3$total[at3$car == "Gas"], 33082.81)
  expect_equal(at3$total[at3$car == "Loan"], 34541.91)
  expect_equal(nrow(s), 2 * 10)
})

test_that("a gas-price sweep moves the gas car and leaves the EV alone", {
  cars <- list(
    Gas = example_car,
    EV = modifyList(example_car, list(powertrain = "ev"))
  )
  s <- sweep_totals(cars, example_shared, "gas_price", values = c(3, 4))
  ev <- s$total[s$car == "EV"]
  gas <- s$total[s$car == "Gas"]
  expect_equal(ev[1], ev[2])
  # 400 gallons a year for 3 years, rising 2% a year: a dollar more a gallon
  # costs 400 x (1 + 1.02 + 1.0404) = 1,224.16.
  expect_equal(gas[2] - gas[1], 1224.16)
})

test_that("the current value is added to the range when it falls outside", {
  expect_equal(
    sweep_values("gas_price", 3.19)[1:6],
    c(2, 2.25, 2.5, 2.75, 3, 3.19)
  )
  expect_equal(sweep_values("years", 5), 1:10)
  expect_error(sweep_values("colour"), "unknown setting")
  expect_error(
    sweep_totals(list(A = example_car), example_shared, "colour"),
    "unknown setting"
  )
})

test_that("a car that cannot be computed gets NA instead of stopping the sweep", {
  cars <- list(
    Fine = example_car,
    UsedLease = modifyList(
      example_car,
      list(condition = "used", age = 3, method = "lease")
    )
  )
  s <- sweep_totals(cars, example_shared, "miles", values = c(10000, 12000))
  expect_true(all(is.na(s$total[s$car == "UsedLease"])))
  expect_false(any(is.na(s$total[s$car == "Fine"])))
})

test_that("sweep_cheapest collapses the cheapest car into runs", {
  s <- data.frame(
    car = rep(c("A", "B"), each = 5),
    value = rep(1:5, 2),
    total = c(10, 20, 30, 40, 50, 15, 20, 25, NA, 45),
    stringsAsFactors = FALSE
  )
  # 1: A; 2: tie, goes to A (listed first); 3: B; 4: only A computed; 5: B.
  expect_equal(
    sweep_cheapest(s),
    data.frame(
      car = c("A", "B", "A", "B"),
      from = c(1, 3, 4, 5),
      to = c(2, 3, 4, 5),
      stringsAsFactors = FALSE
    )
  )
  expect_equal(nrow(sweep_cheapest(s[0, ])), 0)
})

test_that("the years label is singular for one year", {
  fmt <- sweep_settings$years$format
  expect_equal(fmt(c(1, 5)), c("1 year", "5 years"))
})

test_that("a lease is not swept over years, and says why", {
  # The lease term follows the years kept while the entered residual stays
  # fixed, so a years sweep of a lease would compare meaningless leases.
  cars <- list(L = modifyList(example_car, list(method = "lease")))
  s <- sweep_totals(cars, example_shared, "years", values = c(2, 3))
  expect_true(all(is.na(s$total)))
  expect_match(s$reason[1], "not swept over years")
  m <- sweep_totals(cars, example_shared, "miles", values = 12000)
  expect_equal(m$total, 35100.24)
})

test_that("a hand-entered value and the same range value count once", {
  # seq(0.08, 0.30, 0.02)[8] is 0.22000000000000003, not 0.22.
  expect_equal(sum(abs(sweep_values("elec_price", 0.22) - 0.22) < 1e-9), 1)
  expect_equal(length(sweep_values("elec_price", 0.22)), 12)
})
