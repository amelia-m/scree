# Run the cost engine's tests. From the cairn folder (cairns/car-shopping):
#   Rscript tests/run-tests.R
# Exits non-zero if any test fails.
testthat::test_dir(
  file.path("tests", "testthat"),
  reporter = testthat::ProgressReporter$new(show_praise = FALSE),
  stop_on_failure = TRUE
)
