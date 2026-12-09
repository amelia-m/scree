# Nebraska yearly registration options added 2026-12-09 (task contract v1.0,
# agent D): cars newer than the current model year after period 2, salvage
# titles, exemption from the motor vehicle tax and fee, the city wheel tax, and
# leases where the lessor paid the sales tax up front.

# Hand derivation for a gas car newer than the current model year, MSRP
# $34,500 (base tax $580, 60-3,187(3)(a); fee band $20, 60-3,190(4)(b)),
# registration fee $15 and fund fees $5.50:
# The schedules go by age category and the current model year is the first
# year (60-3,187(5), 60-3,190(8)), so this car is one category behind its
# registration period from period 2 on.
# Period 3: category 2, tax 580 x 0.90 = 522.00; fee category 2, 20 x 1.00 =
#   20.00 (60-3,190(9): initial fee for six periods); total 522.00 + 20.00 +
#   15.00 + 5.50 = 562.50.
# Period 7: category 6, tax 580 x 0.51 = 295.80; fee category 6, 20 x 0.70 =
#   14.00; total 295.80 + 14.00 + 15.00 + 5.50 = 330.30.
test_that("a newer-than-current-model-year car is one age category behind after period 2 (bug: v0 looked the fraction up by period)", {
  p3 <- ne_yearly_registration(34500, 3, "gas", TRUE)
  expect_equal(p3$motor_vehicle_tax, 522.00)
  expect_equal(p3$motor_vehicle_fee, 20.00)
  expect_equal(p3$total_yearly, 562.50)

  p7 <- ne_yearly_registration(34500, 7, "gas", TRUE)
  expect_equal(p7$motor_vehicle_tax, 295.80)
  expect_equal(p7$motor_vehicle_fee, 14.00)
  expect_equal(p7$total_yearly, 330.30)
})

test_that("a newer car pays the initial tax in period 1 and no tax from period 15", {
  expect_equal(
    ne_yearly_registration(34500, 1, "gas", TRUE)$motor_vehicle_tax,
    580
  )
  # Period 14 is category 13 (0.07); period 15 is category 14 (0.00).
  expect_equal(
    ne_yearly_registration(34500, 14, "gas", TRUE)$motor_vehicle_tax,
    40.60
  )
  expect_equal(
    ne_yearly_registration(34500, 15, "gas", TRUE)$motor_vehicle_tax,
    0
  )
})

# 60-3,187(8): a previous-salvage title cuts the tax by 25%. MSRP $30,000 is
# in the $30,000 to $31,999 band, base tax $500; year 1, 500 x 1.00 x 0.75 =
# 375.00. The fee is not cut: 20.00. Total 375 + 20 + 15 + 5.50 = 415.50.
test_that("a salvage title cuts the motor vehicle tax by 25% but not the fee", {
  plain <- ne_yearly_registration(30000, 1, "gas")
  salvage <- ne_yearly_registration(30000, 1, "gas", salvage_title = TRUE)
  expect_equal(plain$motor_vehicle_tax, 500)
  expect_equal(salvage$motor_vehicle_tax, 375)
  expect_equal(salvage$motor_vehicle_fee, 20)
  expect_equal(salvage$total_yearly, 415.50)
  # With the period-2 rule for a newer car: 500 x 0.95 x 0.75 = 356.25.
  expect_equal(
    ne_yearly_registration(
      30000,
      2,
      "gas",
      TRUE,
      salvage_title = TRUE
    )$motor_vehicle_tax,
    356.25
  )
})

# 60-3,185 and 60-3,190(1): an exempt car pays no tax and no fee. An EV keeps
# its $150 alternative fuel fee and the $15 + $5.50 registration charges:
# total 170.50.
test_that("an exempt car pays no motor vehicle tax or fee, but the other charges stay", {
  r <- ne_yearly_registration(52000, 1, "ev", exempt_from_tax_and_fee = TRUE)
  expect_equal(r$motor_vehicle_tax, 0)
  expect_equal(r$motor_vehicle_fee, 0)
  expect_equal(r$alternative_fuel_fee, 150)
  expect_equal(r$total_yearly, 170.50)
})

# Lincoln wheel tax, $74 a year, added to each year's bill. Without it, a
# $34,500 gas car totals 620.50 in year 1 and 562.50 in year 3 (580 x 0.80 =
# 464.00 + 20 + 20.50 = 504.50 for an ordinary car in year 3).
test_that("the Lincoln wheel tax adds $74 to each year's registration", {
  expect_equal(ne_wheel_tax_lincoln, 74)
  years <- 1:3
  without <- vapply(
    years,
    function(y) ne_yearly_registration(34500, y, "gas")$total_yearly,
    numeric(1)
  )
  with <- vapply(
    years,
    function(y) {
      ne_yearly_registration(
        34500,
        y,
        "gas",
        wheel_tax = ne_wheel_tax_lincoln
      )$total_yearly
    },
    numeric(1)
  )
  expect_equal(without, c(620.50, 562.50, 504.50))
  expect_equal(with, c(694.50, 636.50, 578.50))
  expect_equal(
    ne_yearly_registration(34500, 1, "gas", wheel_tax = 74)$wheel_tax,
    74
  )
})

test_that("the new options default to off and leave the bill unchanged", {
  expect_equal(ne_yearly_registration(34500, 1, "gas")$wheel_tax, 0)
  expect_equal(ne_yearly_registration(34500, 1, "gas")$total_yearly, 620.50)
  expect_error(ne_yearly_registration(34500, 1, "gas", wheel_tax = -1))
})

# Lessor's option (316 NAC 1-019.07): with the tax paid by the lessor up front,
# no sales tax is charged on the payments or at signing. Omaha: 5.5% + 1.5%.
test_that("a lease whose lessor paid the tax up front carries no tax on payments or at signing", {
  normal <- ne_lease_tax_rates(0.055, 0.015)
  expect_equal(normal$monthly_tax_rate, 0.07)
  expect_equal(normal$signing_tax_rate, 0.07)
  upfront <- ne_lease_tax_rates(0.055, 0.015, lessor_paid_tax_up_front = TRUE)
  expect_equal(upfront$monthly_tax_rate, 0)
  expect_equal(upfront$signing_tax_rate, 0)
  # Passed to lease_payment(): the monthly tax disappears.
  pay <- function(rates) {
    lease_payment(31150, 2500, 18000, 36, 0.0025, rates$monthly_tax_rate)
  }
  expect_gt(pay(normal)$monthly_tax, 0)
  expect_equal(pay(upfront)$monthly_tax, 0)
})
