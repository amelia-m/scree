# The sources table behind the app's "Sources and assumptions" section.

test_that("every source row has a link or says why not, and a checked date", {
  src <- cost_sources[cost_sources$kind != "assumption", ]
  expect_true(nrow(src) > 0)
  no_link <- src$id[!nzchar(src$url) & !grepl("No link", src$note)]
  expect_identical(no_link, character(0))
  linked <- src[nzchar(src$url), ]
  expect_true(all(grepl("^https://", linked$url)))
  opened <- linked[!grepl("Link not opened by us", linked$note), ]
  expect_true(all(grepl("^\\d{4}-\\d{2}-\\d{2}$", opened$checked)))
  # A link we could not open carries no checked date.
  expect_true(all(!nzchar(linked$checked[!linked$id %in% opened$id])))
  expect_true(all(nzchar(src$source)))
})

test_that("every assumption says why, and the kinds and ids are known", {
  a <- cost_sources[cost_sources$kind == "assumption", ]
  expect_true(all(nzchar(a$note)))
  expect_true(all(
    cost_sources$kind %in% c("source", "unconfirmed", "assumption")
  ))
  expect_false(anyDuplicated(cost_sources$id) > 0)
})

test_that("figures in the sources table match the engine's settings", {
  value_of <- function(id) cost_sources$value[cost_sources$id == id]
  expect_match(
    value_of("wheel_tax_lincoln"),
    paste0("$", ne_wheel_tax_lincoln),
    fixed = TRUE
  )
  expect_match(
    value_of("salvage"),
    paste0((1 - ne_salvage_tax_share) * 100, "%"),
    fixed = TRUE
  )
  expect_match(
    value_of("alt_fuel_fee"),
    paste0("$", ne_alternative_fuel_fee[["ev"]]),
    fixed = TRUE
  )
  expect_match(
    value_of("alt_fuel_fee"),
    paste0("$", ne_alternative_fuel_fee[["phev"]]),
    fixed = TRUE
  )
  expect_match(
    value_of("loan_rates"),
    sprintf(
      "New %.2f%% to %.2f%%",
      min(experian_tiers$new_apr),
      max(experian_tiers$new_apr)
    ),
    fixed = TRUE
  )
  typ <- depreciation_bands[depreciation_bands$band == "typical", ]
  expect_match(
    value_of("dep_typical"),
    sprintf("%.1f%% the first year, then %.1f%%", typ$d1 * 100, typ$d * 100),
    fixed = TRUE
  )
  wt <- ne_wheel_tax_cities
  expect_match(
    value_of("wheel_tax_omaha"),
    paste0("$", wt$amount[wt$city == "Omaha"]),
    fixed = TRUE
  )
  expect_match(
    value_of("wheel_tax_hastings"),
    paste0("$", wt$amount[wt$city == "Hastings"]),
    fixed = TRUE
  )
  expect_match(
    value_of("savings_rate"),
    paste0(default_savings_rate * 100, "%"),
    fixed = TRUE
  )
})

test_that("the app's fixed values and defaults match the sources table", {
  value_of <- function(id) cost_sources$value[cost_sources$id == id]
  money <- function(x) paste0("$", formatC(x, format = "f", digits = 2))
  expect_match(
    value_of("state_sales_tax"),
    paste0(ne_state_sales_rate * 100, "%"),
    fixed = TRUE
  )
  cities <- ne_wheel_tax_cities
  for (k in seq_len(nrow(cities))) {
    expect_match(
      value_of("local_sales_tax"),
      sprintf(
        "%s %s%%",
        cities$city[k],
        format(cities$local_sales_rate[k] * 100, nsmall = 1)
      ),
      fixed = TRUE
    )
  }
  expect_match(value_of("gas_price"), money(default_gas_price), fixed = TRUE)
  expect_match(
    value_of("gas_growth"),
    paste0(default_gas_growth * 100, "%"),
    fixed = TRUE
  )
  expect_match(value_of("elec_price"), money(default_elec_price), fixed = TRUE)
  expect_match(
    value_of("insurance"),
    format(default_insurance, big.mark = ","),
    fixed = TRUE
  )
  expect_match(value_of("doc_fee"), paste0("$", default_doc_fee), fixed = TRUE)
  expect_match(
    value_of("disposition_fee"),
    paste0("$", default_disposition_fee),
    fixed = TRUE
  )
  expect_match(
    value_of("overage"),
    money(default_overage_per_mile),
    fixed = TRUE
  )
})
