# One-setting sweep: each car's total cost as one shared setting moves across
# a fixed range, everything else held as entered. Answers "if I keep it 8
# years instead of 5, which car wins?" or "at what gas price does the hybrid
# pay off?".
#
# The ranges are fixed (not user-entered) to keep the app's inputs and link
# short; each covers the values a Nebraska buyer is likely to try, and the
# current value is added if it falls outside. Changing a range changes no
# saved link.

sweep_settings <- list(
  years = list(
    label = "Years you keep it",
    values = 1:10,
    format = function(x) {
      sprintf("%d %s", as.integer(x), ifelse(x == 1, "year", "years"))
    }
  ),
  miles = list(
    label = "Miles a year",
    values = seq(6000, 24000, 2000),
    format = function(x) sprintf("%s miles", format(x, big.mark = ","))
  ),
  gas_price = list(
    label = "Gas price ($/gal)",
    values = seq(2, 5, 0.25),
    format = function(x) sprintf("$%.2f a gallon", x)
  ),
  elec_price = list(
    label = "Electricity ($/kWh)",
    values = seq(0.08, 0.30, 0.02),
    format = function(x) sprintf("$%.2f a kWh", x)
  ),
  savings_rate = list(
    label = "Savings rate",
    values = seq(0, 0.08, 0.01),
    format = function(x) sprintf("%g%%", x * 100)
  )
)

# The values swept for a setting: its fixed range plus the current value.
sweep_values <- function(setting, current = NULL) {
  if (!setting %in% names(sweep_settings)) {
    stop(sprintf("sweep_values: unknown setting '%s'", setting))
  }
  # Rounded, so a range value such as 0.22 (stored as 0.22000000000000003
  # by seq()) and the same value entered by hand count as one.
  v <- round(sweep_settings[[setting]]$values, 6)
  if (!is.null(current) && !is.na(current)) {
    v <- sort(unique(c(v, round(current, 6))))
  }
  v
}

# cars: a named list of car lists as compare_car() takes them (names are the
# car names shown). Returns a data.frame with car, value, total and reason; a
# car that cannot be computed at a value gets total NA and the reason, rather
# than stopping the sweep. Leases are not swept over years: the engine ties
# the lease term to the years kept while the residual entered stays fixed, so
# a 1-year or 10-year lease from the same inputs would mean nothing.
sweep_totals <- function(
  cars,
  shared,
  setting,
  values = sweep_values(setting, shared[[setting]]),
  scenario = "typical",
  band = "typical"
) {
  if (!setting %in% names(sweep_settings)) {
    stop(sprintf("sweep_totals: unknown setting '%s'", setting))
  }
  if (length(cars) == 0) {
    return(data.frame(
      car = character(0),
      value = numeric(0),
      total = numeric(0),
      reason = character(0)
    ))
  }
  if (is.null(names(cars)) || any(!nzchar(names(cars)))) {
    stop("sweep_totals: cars must be a named list")
  }
  rows <- list()
  # By position, so two cars given the same name are both swept.
  for (i in seq_along(cars)) {
    name <- names(cars)[i]
    car <- cars[[i]]
    one <- lapply(values, function(x) {
      if (setting == "years" && identical(car$method, "lease")) {
        return(list(
          total = NA_real_,
          reason = "a lease is not swept over years (its term follows the years kept)"
        ))
      }
      sh <- shared
      sh[[setting]] <- x
      tryCatch(
        list(
          total = compare_car(car, sh, scenario, band)$total,
          reason = NA_character_
        ),
        error = function(e) list(total = NA_real_, reason = conditionMessage(e))
      )
    })
    rows[[i]] <- data.frame(
      car = name,
      value = values,
      total = vapply(one, function(o) o$total, numeric(1)),
      reason = vapply(one, function(o) o$reason, character(1)),
      stringsAsFactors = FALSE
    )
  }
  out <- do.call(rbind, rows)
  rownames(out) <- NULL
  out
}

# Which car is cheapest at each value, collapsed into runs: one row per
# stretch of the range where the same car is cheapest (ties go to the car
# listed first). Values where no car could be computed are left out.
sweep_cheapest <- function(sweep) {
  ok <- sweep[!is.na(sweep$total), ]
  if (nrow(ok) == 0) {
    return(data.frame(car = character(0), from = numeric(0), to = numeric(0)))
  }
  car_order <- unique(sweep$car)
  values <- sort(unique(ok$value))
  best <- vapply(
    values,
    function(x) {
      at <- ok[ok$value == x, ]
      at <- at[order(match(at$car, car_order)), ]
      at$car[which.min(at$total)]
    },
    character(1)
  )
  runs <- rle(best)
  ends <- cumsum(runs$lengths)
  starts <- ends - runs$lengths + 1
  data.frame(
    car = runs$values,
    from = values[starts],
    to = values[ends],
    stringsAsFactors = FALSE
  )
}
