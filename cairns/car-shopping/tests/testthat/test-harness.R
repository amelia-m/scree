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
  expect_error(dep_fit(30000, c(3, 3), c(20000, 21000)))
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
