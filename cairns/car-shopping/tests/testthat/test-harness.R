# The checks the fixture tests rely on, shown to be able to fail.

fixture_by_id <- function(id) {
  Filter(function(c) c$id == id, load_fixtures())[[1]]
}

test_that("a case missing an input fails and names the case and the input", {
  case <- fixture_by_id("loan_normal_60mo")
  case$inputs$apr <- NULL
  expect_error(run_case(case), "loan_normal_60mo: missing input\\(s\\) apr")
})

test_that("a case with an unknown formula group fails by name", {
  case <- fixture_by_id("loan_normal_60mo")
  case$formula_group <- "boat"
  expect_error(run_case(case), "unknown formula group 'boat'")
})

test_that("round_cents rounds halves up, including ones binary floats store low", {
  expect_equal(round_cents(2.675), 2.68)
  expect_equal(round_cents(0.125), 0.13)
  expect_equal(round_cents(1.004), 1.00)
  expect_equal(round_cents(-2.675), -2.68)
})

test_that("dep_fit refuses a single age, which cannot separate d1 from d", {
  expect_error(
    dep_fit(30000, c(3, 3), c(20000, 21000)),
    "two or more different ages"
  )
})

# Regression tests for the 2026-12-06 local review findings.

test_that("a tiny loan whose rounded payment overpays stops instead of a negative final payment", {
  expect_error(loan_schedule(1, 0, 60), "overpays")
})

test_that("a negative MSRP stops instead of returning an empty bill", {
  expect_error(ne_yearly_registration(-5, 1))
})

test_that("dep_fit stops when prices rise with age, naming the bad rates", {
  expect_error(
    dep_fit(30000, c(1, 2, 3), c(20000, 21000, 22000)),
    "rise with age"
  )
})

test_that("a lease with the residual above the adjusted cap cost stops", {
  expect_error(
    lease_payment(20000, 5000, 18000, 36, 0.002),
    "residual is above"
  )
})

test_that("a lease with a fractional term stops", {
  expect_error(lease_payment(30000, 0, 18000, 36.5, 0.002))
})

# Regression tests for the 2026-12-09 repository review.

test_that("Nebraska base tax switches band exactly at each table edge", {
  # 60-3,187 table: under $4,000 is $25; $4,000 starts $35; $12,000 starts
  # $140; $100,000 and over is $1,900.
  edges <- c(3999, 4000, 11999, 12000, 99999, 100000)
  expect_equal(
    vapply(edges, ne_base_tax, numeric(1)),
    c(25, 35, 100, 140, 1860, 1900)
  )
})

test_that("maintenance for a used car starts at its age and caps the repair age at 15", {
  # Bought in its 6th year: the first year already carries the repair term.
  m <- maintenance_by_year(2, 12000, 30000, first_age = 6, cpi_ratio = 1)
  expect_equal(m[1], 1844.91)
  # Year 20 uses the year 15 coefficient: 15/300 x 1.822119 x 12,000 +
  # $1,407.60 = $2,500.87.
  old <- maintenance_by_year(1, 12000, 30000, first_age = 20, cpi_ratio = 1)
  expect_equal(old, 2500.87)
})

test_that("maintenance names a bad category, vehicle type or powertrain", {
  expect_error(maintenance_by_year(1, 12000, 30000, category = "boat"), "boat")
  expect_error(
    maintenance_by_year(1, 12000, 30000, vehicle_type = "van"),
    "van"
  )
  expect_error(
    maintenance_by_year(1, 12000, 30000, powertrain = "diesel"),
    "diesel"
  )
  # Regression: match.arg() accepted "p" as "phev".
  expect_error(maintenance_by_year(1, 12000, 30000, powertrain = "p"), "'p'")
})
