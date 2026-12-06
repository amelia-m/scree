# The checks the fixture tests rely on, shown to be able to fail.

test_that("a case missing an input fails and names the case and the input", {
  case <- load_fixtures()[[1]]
  case$inputs$apr <- NULL
  expect_error(run_case(case), "loan_normal_60mo: missing input\\(s\\) apr")
})

test_that("a case with an unknown formula group fails by name", {
  case <- load_fixtures()[[1]]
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
