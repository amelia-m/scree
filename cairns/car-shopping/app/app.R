# Trial app: compare up to four cars on total cost of ownership in Nebraska.
# Run locally from the cairn folder: shiny::runApp("app")
# Build the in-browser version: Rscript app/build-site.R
#
# The inputs are saved in the link (after "#"), so a bookmarked or shared
# link reopens the same comparison. Input keys are short and fixed: never
# rename one, or old links stop restoring it (see R/link_state.R).

library(shiny)

engine_dir <- if (dir.exists("R")) "R" else file.path("..", "R")
for (f in list.files(engine_dir, pattern = "\\.R$", full.names = TRUE)) {
  source(f, local = TRUE)
}

n_cars <- 4
tiers <- experian_tiers$tier

# Every input and its default. Example values, not recommendations.
shared_defaults <- list(
  yrs = 5,
  mi = 12000,
  tier = "prime",
  # Kept at 1.5 (its value before the city choice) so links saved with it
  # still restore it; it only prefills the Other and No city boxes.
  lr = 1.5,
  gp = default_gas_price,
  ep = default_elec_price,
  sr = default_savings_rate * 100,
  scn = "typical",
  band = "typical",
  wtc = default_city,
  wt = 0,
  sw = "years"
)

# City choices from ne_wheel_tax_cities (R/nebraska.R): each sets both the
# wheel tax and the local sales tax rate. "none" is outside any city with a
# wheel tax (local rate entered); "other" takes both as entered. Default
# Lincoln (Amelia, 2026-12-09: "Input, Lincoln default"; 2026-12-11: one city
# choice for both). Keys wtc, wt and lr are unchanged, so old links restore.
wheel_tax_choices <- c(
  stats::setNames(
    ne_wheel_tax_cities$city,
    sprintf(
      "%s: wheel tax %s%s, sales tax %s%%",
      ne_wheel_tax_cities$city,
      ifelse(
        ne_wheel_tax_cities$amount > 0,
        paste0("$", ne_wheel_tax_cities$amount),
        "none"
      ),
      ifelse(ne_wheel_tax_cities$status == "confirmed", "", " (unconfirmed)"),
      vapply(
        ne_wheel_tax_cities$local_sales_rate * 100,
        format,
        character(1),
        nsmall = 1
      )
    )
  ),
  "No city wheel tax (enter the local sales tax)" = "none",
  "Other city (enter both)" = "other"
)
car_defaults <- function(i) {
  examples <- list(
    list(
      on = TRUE,
      n = "Car A",
      cond = "new",
      p = 32000,
      m = 32000,
      pt = "gas",
      meth = "loan"
    ),
    list(
      on = TRUE,
      n = "Car B",
      cond = "used",
      p = 22000,
      m = 32000,
      pt = "gas",
      meth = "loan"
    ),
    list(
      on = FALSE,
      n = "Car C",
      cond = "new",
      p = 41000,
      m = 41000,
      pt = "ev",
      meth = "lease"
    ),
    list(
      on = FALSE,
      n = "Car D",
      cond = "new",
      p = 30000,
      m = 30000,
      pt = "hybrid",
      meth = "cash"
    )
  )[[i]]
  d <- c(
    examples,
    list(
      age = 3,
      mpg = 30,
      kwh = 30,
      dn = 3000,
      tm = 60,
      res = 58,
      al = 12000,
      cd = 2000,
      ins = default_insurance,
      sv = FALSE,
      ex = FALSE
    )
  )
  stats::setNames(d, paste0("c", i, names(d)))
}
defaults <- c(
  shared_defaults,
  do.call(c, lapply(seq_len(n_cars), car_defaults))
)

# Allowed values for the inputs that must be one of a set, so a link with any
# other value keeps the default instead of blanking the input.
link_choices <- c(
  list(
    tier = tiers,
    wtc = unname(wheel_tax_choices),
    scn = c("conservative", "typical", "generous"),
    band = depreciation_bands$band,
    sw = names(sweep_settings)
  ),
  do.call(
    c,
    lapply(seq_len(n_cars), function(i) {
      stats::setNames(
        list(
          c("new", "used"),
          c("gas", "hybrid", "ev"),
          c("cash", "loan", "lease"),
          c(36, 48, 60, 72, 84)
        ),
        paste0("c", i, c("cond", "pt", "meth", "tm"))
      )
    })
  )
)

# Read the link's "#..." from the page Shinylive wraps the app in (same site),
# or from this page when the app runs on its own; write it back the same way.
hash_bridge <- tags$script(HTML(
  "
  function linkWin() {
    try { return window.parent.location.href ? window.parent : window; }
    catch (e) { return window; }
  }
  $(document).on('shiny:connected', function() {
    Shiny.setInputValue('link_hash', linkWin().location.hash, {priority: 'event'});
  });
  Shiny.addCustomMessageHandler('set_link_hash', function(h) {
    var w = linkWin();
    w.history.replaceState(null, '', w.location.pathname + w.location.search + h);
  });
  "
))

# The "Sources and assumptions" section, built from cost_sources
# (R/sources.R): every figure from outside links to where it came from, and
# every assumption is labelled as one.
source_link <- function(label, url, ...) {
  tags$a(label, href = url, target = "_blank", rel = "noopener", ...)
}

# Turns any https:// address inside a note into a link.
linkify <- function(text) {
  hits <- gregexpr("https://[^ ]+[^ .,;)]", text)[[1]]
  if (hits[1] == -1) {
    return(text)
  }
  urls <- regmatches(text, list(hits))[[1]]
  rest <- regmatches(text, list(hits), invert = TRUE)[[1]]
  out <- list(rest[1])
  for (k in seq_along(urls)) {
    out <- c(out, list(source_link(urls[k], urls[k]), rest[k + 1]))
  }
  out
}

sources_section <- function(src = cost_sources) {
  kind_label <- c(
    source = "Source",
    unconfirmed = "Unconfirmed source",
    assumption = "Assumption"
  )
  rows <- lapply(seq_len(nrow(src)), function(i) {
    r <- src[i, ]
    where <- if (r$kind == "assumption") {
      tags$td(tags$strong("Assumption."), r$note)
    } else {
      tags$td(
        tags$strong(paste0(kind_label[[r$kind]], ":")),
        if (nzchar(r$url)) {
          source_link(r$source, r$url, .noWS = "after")
        } else {
          tags$span(r$source, .noWS = "after")
        },
        if (nzchar(r$checked)) paste0(" (checked ", r$checked, ").") else ".",
        linkify(r$note)
      )
    }
    tags$tr(tags$td(r$item), tags$td(r$value), where)
  })
  tags$details(
    tags$summary("Sources and assumptions"),
    p(
      "Where each figure comes from. A source is linked; an assumption is",
      "our own choice, with no outside source behind it, and is labelled.",
      "Values called a default are inputs you can change above; the others",
      "(sales tax rate, fees, gas price growth, lease term, rounding) are",
      "fixed in this trial."
    ),
    tags$table(
      class = "table table-condensed",
      tags$thead(tags$tr(
        tags$th("What"),
        tags$th("Value used"),
        tags$th("Where it comes from")
      )),
      tags$tbody(rows)
    )
  )
}

car_panel <- function(i) {
  k <- function(x) paste0("c", i, x)
  d <- car_defaults(i)
  v <- function(x) d[[k(x)]]
  ns_cond <- function(field, value) sprintf("input.%s == '%s'", k(field), value)
  column(
    3,
    wellPanel(
      checkboxInput(k("on"), "Include", v("on")),
      textInput(k("n"), "Name", v("n")),
      radioButtons(k("cond"), NULL, c("new", "used"), v("cond"), inline = TRUE),
      conditionalPanel(
        ns_cond("cond", "used"),
        numericInput(k("age"), "Age when bought (years)", v("age"), 1, 15, 1)
      ),
      numericInput(k("p"), "Price you pay ($)", v("p"), 0, step = 500),
      numericInput(k("m"), "MSRP when new ($)", v("m"), 0, step = 500),
      selectInput(k("pt"), "Powertrain", c("gas", "hybrid", "ev"), v("pt")),
      conditionalPanel(
        sprintf("input.%s != 'ev'", k("pt")),
        numericInput(k("mpg"), "Combined MPG", v("mpg"), 5, 150)
      ),
      conditionalPanel(
        ns_cond("pt", "ev"),
        numericInput(k("kwh"), "kWh per 100 miles", v("kwh"), 10, 80)
      ),
      selectInput(k("meth"), "Pay by", c("cash", "loan", "lease"), v("meth")),
      conditionalPanel(
        ns_cond("meth", "loan"),
        numericInput(k("dn"), "Down payment ($)", v("dn"), 0, step = 500),
        selectInput(
          k("tm"),
          "Loan term (months)",
          c(36, 48, 60, 72, 84),
          v("tm")
        )
      ),
      conditionalPanel(
        ns_cond("meth", "lease"),
        numericInput(k("res"), "Residual (% of MSRP)", v("res"), 10, 90),
        numericInput(
          k("al"),
          "Miles allowed a year",
          v("al"),
          5000,
          step = 1000
        ),
        numericInput(k("cd"), "Cash down ($)", v("cd"), 0, step = 500)
      ),
      numericInput(k("ins"), "Insurance a year ($)", v("ins"), 0, step = 50),
      checkboxInput(k("sv"), "Salvage title", v("sv")),
      checkboxInput(k("ex"), "Exempt from motor vehicle tax and fee", v("ex"))
    )
  )
}

ui <- fluidPage(
  hash_bridge,
  tags$style(HTML(
    ".shared-settings { border: 2px solid #337ab7; border-radius: 6px;",
    "padding: 4px 15px 0; margin-bottom: 20px; background: #f4f8fc; }",
    ".shared-settings h3 { margin-top: 10px; }"
  )),
  titlePanel("Car cost comparer (trial)"),
  p(
    "Total cost of owning or leasing each car over the years you keep it,",
    "in Nebraska: price, tax and fees, loan or lease payments, fuel,",
    "registration, maintenance and insurance, interest your cash could have",
    "earned, minus what the car is worth when you sell it.",
    "Your inputs are saved in this page's link: bookmark it to come back."
  ),
  div(
    class = "shared-settings",
    h3("Settings for every car"),
    p(
      class = "text-muted",
      "These apply to all the cars below: the same years, miles, credit,",
      "prices and taxes for each, so the comparison is like for like."
    ),
    fluidRow(
      column(
        2,
        numericInput("yrs", "Years you keep it", shared_defaults$yrs, 1, 10, 1),
        numericInput(
          "mi",
          "Miles a year",
          shared_defaults$mi,
          1000,
          step = 1000
        ),
        selectInput("tier", "Credit tier", tiers, shared_defaults$tier)
      ),
      column(
        2,
        numericInput(
          "gp",
          "Gas price ($/gal)",
          shared_defaults$gp,
          0,
          step = 0.05
        ),
        helpText("Used by gas and hybrid cars."),
        numericInput(
          "ep",
          "Electricity ($/kWh)",
          shared_defaults$ep,
          0,
          step = 0.01
        ),
        helpText("Used only by EVs.")
      ),
      column(
        2,
        numericInput("sr", "Savings rate (%)", shared_defaults$sr, 0, 20, 0.5),
        selectInput(
          "scn",
          "Rate scenario",
          c("conservative", "typical", "generous"),
          shared_defaults$scn
        ),
        selectInput(
          "band",
          "Depreciation",
          depreciation_bands$band,
          shared_defaults$band
        )
      ),
      column(
        4,
        selectInput(
          "wtc",
          "Your city (where the car is registered)",
          wheel_tax_choices,
          shared_defaults$wtc,
          width = "100%"
        ),
        conditionalPanel(
          "input.wtc == 'other'",
          numericInput(
            "wt",
            "Wheel tax a year ($)",
            shared_defaults$wt,
            0,
            step = 5
          )
        ),
        conditionalPanel(
          "input.wtc == 'other' || input.wtc == 'none'",
          numericInput(
            "lr",
            "Local sales tax (%)",
            shared_defaults$lr,
            0,
            3,
            0.25
          ),
          helpText(
            "Find it in the",
            tags$a(
              "Department of Revenue's rate chart",
              href = "https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_01-01-2027.pdf",
              target = "_blank",
              .noWS = "after"
            ),
            "."
          )
        ),
        helpText("Sets the city wheel tax and the local sales tax.")
      )
    ),
  ),
  h3("The cars"),
  p(
    class = "text-muted",
    "Each car's own details. Tick Include to compare it."
  ),
  fluidRow(lapply(seq_len(n_cars), car_panel)),
  fluidRow(
    column(
      12,
      tags$details(
        tags$summary("About the wheel tax, salvage titles and exemptions"),
        p(
          "Wheel tax: a yearly city fee paid with registration, only inside",
          "city limits (not the surrounding zoning area). Nebraska keeps no",
          "list of cities' amounts. Lincoln's is from the",
          tags$a(
            "city's wheel tax page",
            href = "https://lincoln.ne.gov/WheelTax",
            target = "_blank"
          ),
          "(read 2026-12-09). Omaha's and Hastings's come from search",
          "summaries, because their pages refused automated reading, and",
          "according to the Platte Institute, Grand Island replaced its wheel",
          "tax with a higher sales tax; check these with your city or county",
          "treasurer.",
          "For any other city, choose Other city."
        ),
        p(
          "Salvage title: Nebraska cuts the yearly motor vehicle tax by 25%",
          tags$a(
            "(Neb. Rev. Stat. 60-3,187(8))",
            href = "https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187",
            target = "_blank",
            .noWS = "after"
          ),
          ". Enter the lower price you pay; the expected sale value still",
          "uses the normal depreciation bands, so it is likely too high for a",
          "salvage car."
        ),
        p(
          "Exempt from motor vehicle tax and fee",
          tags$a(
            "(Neb. Rev. Stat. 60-3,185)",
            href = "https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C185",
            target = "_blank",
            .noWS = "after"
          ),
          ". Other taxes and fees (sales tax, registration and plate fees,",
          "the EV fee, wheel tax) still apply. The exemptions for a personal",
          "car:"
        ),
        tags$ul(
          tags$li(
            "One car of a disabled or blind veteran, from 2026:",
            tags$a(
              "Nebraska Department of Veterans' Affairs",
              href = "https://veterans.nebraska.gov/vehicletax",
              target = "_blank"
            ),
            "(apply within 30 days of buying)."
          ),
          tags$li(
            "Active-duty military stationed in Nebraska under orders, or their",
            "spouse, who are residents of another state:",
            tags$a(
              "DMV non-resident registration",
              href = "https://dmv.nebraska.gov/node/519",
              target = "_blank"
            ),
            "(under Military Personnel)."
          ),
          tags$li(
            "Cars \"owned by Indians who are members of an Indian tribe\"",
            "(the statute's words). For a car registered in Indian country,",
            "the claim form is",
            tags$a(
              "Department of Revenue Form 26",
              href = "https://revenue.nebraska.gov/sites/revenue.nebraska.gov/files/doc/tax-forms/f_26.pdf",
              target = "_blank",
              .noWS = "after"
            ),
            ". Sales tax may also be exempt; this app still charges it."
          )
        )
      )
    )
  ),
  h3("Results"),
  tableOutput("results"),
  plotOutput("totals_plot", height = "260px"),
  h3("What if one setting changes?"),
  p(
    class = "text-muted",
    "Each car's total cost as one of the settings for every car moves",
    "across a range, with everything else as entered above. The dashed",
    "line is the value you entered. Rate scenario and depreciation are as",
    "chosen above."
  ),
  selectInput(
    "sw",
    "Setting to vary",
    stats::setNames(
      names(sweep_settings),
      vapply(sweep_settings, function(x) x$label, character(1))
    ),
    shared_defaults$sw
  ),
  plotOutput("sweep_plot", height = "320px"),
  uiOutput("sweep_summary"),
  p(
    class = "text-muted",
    paste0(
      "Rates: Experian ",
      experian_as_of,
      " averages by tier; conservative and generous are"
    ),
    "halfway to the next tier. Typical depreciation: BLS-based; slower and",
    "faster bands are assumptions. Nebraska state",
    "tax 5.5% plus the local rate. Lease term equals the years you keep it.",
    "A trial: plug-in hybrids and leases of used cars are not here yet.",
    "Every figure's source, and every assumption, is listed below."
  ),
  sources_section()
)

server <- function(input, output, session) {
  restored <- reactiveVal(FALSE)
  # The link is written back only once the restored values have reached the
  # inputs (or after a few seconds), so restoring never overwrites the link
  # with the defaults.
  target <- NULL
  restored_at <- NULL
  synced <- FALSE

  observeEvent(
    input$link_hash,
    {
      vals <- link_decode(input$link_hash, defaults, link_choices)
      target <<- vals
      restored_at <<- Sys.time()
      for (key in names(vals)) {
        val <- vals[[key]]
        if (identical(val, defaults[[key]])) {
          next
        }
        if (is.logical(val)) {
          updateCheckboxInput(session, key, value = val)
        } else if (grepl("cond$", key)) {
          updateRadioButtons(session, key, selected = val)
        } else if (
          key %in%
            c("tier", "scn", "band", "wtc") ||
            grepl("(pt|meth|tm)$", key)
        ) {
          updateSelectInput(session, key, selected = as.character(val))
        } else if (is.numeric(defaults[[key]])) {
          updateNumericInput(session, key, value = val)
        } else {
          updateTextInput(session, key, value = val)
        }
      }
      restored(TRUE)
    },
    once = TRUE
  )

  current <- reactive({
    vals <- lapply(names(defaults), function(key) input[[key]])
    names(vals) <- names(defaults)
    # Select inputs arrive as text; the loan terms are numbers.
    for (key in grep("tm$", names(vals), value = TRUE)) {
      vals[[key]] <- suppressWarnings(as.numeric(vals[[key]]))
    }
    vals
  })

  observe({
    req(restored())
    cur <- current()
    if (!synced) {
      same <- vapply(
        names(target),
        function(k) {
          identical(format_link_value(cur[[k]]), format_link_value(target[[k]]))
        },
        logical(1)
      )
      waited <- as.numeric(difftime(Sys.time(), restored_at, units = "secs"))
      if (!all(same) && waited < 3) {
        invalidateLater(250)
        return()
      }
      synced <<- TRUE
    }
    session$sendCustomMessage("set_link_hash", link_encode(cur, defaults))
  })

  # The validated inputs: the shared settings and the included cars, each car
  # named as entered. Used by the results table and the sweep.
  model_inputs <- reactive({
    req(restored())
    v <- current()
    validate(
      need(
        is.numeric(v$yrs) &&
          !is.na(v$yrs) &&
          v$yrs >= 1 &&
          v$yrs <= 10 &&
          v$yrs == round(v$yrs),
        "Years you keep it: a whole number from 1 to 10."
      ),
      need(
        is.numeric(v$mi) && !is.na(v$mi) && v$mi > 0,
        "Miles a year: a number above 0."
      ),
      need(
        !v$wtc %in% c("none", "other") ||
          (is.numeric(v$lr) && !is.na(v$lr) && v$lr >= 0 && v$lr <= 3),
        "Local sales tax: a percent from 0 to 3 (for example 1.5)."
      ),
      need(
        is.numeric(v$sr) && !is.na(v$sr) && v$sr >= 0 && v$sr <= 20,
        "Savings rate: a percent from 0 to 20 (for example 4)."
      ),
      need(
        is.numeric(v$gp) && !is.na(v$gp) && v$gp >= 0,
        "Gas price: a number of dollars."
      ),
      need(
        is.numeric(v$ep) && !is.na(v$ep) && v$ep >= 0,
        "Electricity: a number of dollars per kWh."
      ),
      need(
        v$wtc != "other" || (is.numeric(v$wt) && !is.na(v$wt) && v$wt >= 0),
        "Wheel tax: a number of dollars."
      )
    )
    city <- ne_city_local_costs(v$wtc, v$wt, v$lr / 100)
    shared <- list(
      years = v$yrs,
      miles = v$mi,
      tier = v$tier,
      state_rate = ne_state_sales_rate,
      local_rate = city$local_rate,
      gas_price = v$gp,
      gas_growth = default_gas_growth,
      elec_price = v$ep,
      savings_rate = v$sr / 100,
      doc_fee = default_doc_fee,
      disposition_fee = default_disposition_fee,
      overage_per_mile = default_overage_per_mile,
      wheel_tax = city$wheel_tax
    )
    cars <- list()
    for (i in seq_len(n_cars)) {
      g <- function(x) v[[paste0("c", i, x)]]
      if (!isTRUE(g("on"))) {
        next
      }
      car <- list(
        name = g("n"),
        condition = g("cond"),
        age = g("age"),
        price = g("p"),
        msrp = g("m"),
        powertrain = g("pt"),
        mpg = g("mpg"),
        kwh_per_100mi = g("kwh"),
        method = g("meth"),
        down = g("dn"),
        term = g("tm"),
        residual_pct = g("res") / 100,
        allowance = g("al"),
        cash_down = g("cd"),
        insurance = g("ins"),
        salvage = isTRUE(g("sv")),
        exempt = isTRUE(g("ex"))
      )
      cars[[length(cars) + 1]] <- car
    }
    list(
      shared = shared,
      cars = cars,
      scenario = v$scn,
      band = v$band,
      sweep = v$sw
    )
  })

  results <- reactive({
    m <- model_inputs()
    shared <- m$shared
    rows <- list()
    for (car in m$cars) {
      r <- tryCatch(
        {
          one <- compare_car(car, shared, m$scenario, m$band)
          rng <- compare_car_range(car, shared)
          data.frame(
            Car = car$name,
            How = car$method,
            Rate = one$rate,
            `Monthly payment` = if (is.na(one$monthly_payment)) {
              "-"
            } else {
              sprintf(
                "$%s",
                format(one$monthly_payment, big.mark = ",", nsmall = 2)
              )
            },
            `Total cost` = sprintf(
              "$%s",
              format(round(one$total), big.mark = ",")
            ),
            `Range (all scenarios)` = sprintf(
              "$%s to $%s",
              format(round(rng[["low"]]), big.mark = ","),
              format(round(rng[["high"]]), big.mark = ",")
            ),
            `Per month` = sprintf(
              "$%s",
              format(round(one$per_month), big.mark = ",")
            ),
            `Per mile` = sprintf("$%.2f", one$per_mile),
            `Sold for` = if (one$resale > 0) {
              sprintf("$%s", format(round(one$resale), big.mark = ","))
            } else {
              "-"
            },
            check.names = FALSE,
            total_value = one$total
          )
        },
        error = function(e) {
          data.frame(
            Car = car$name,
            How = car$method,
            Rate = "-",
            `Monthly payment` = "-",
            `Total cost` = paste("Cannot compute:", conditionMessage(e)),
            `Range (all scenarios)` = "-",
            `Per month` = "-",
            `Per mile` = "-",
            `Sold for` = "-",
            check.names = FALSE,
            total_value = NA_real_
          )
        }
      )
      rows[[length(rows) + 1]] <- r
    }
    if (length(rows) == 0) {
      return(NULL)
    }
    do.call(rbind, rows)
  })

  output$results <- renderTable(
    {
      r <- results()
      req(r)
      r[, setdiff(names(r), "total_value")]
    },
    striped = TRUE
  )

  sweep_data <- reactive({
    m <- model_inputs()
    req(length(m$cars) > 0, m$sweep %in% names(sweep_settings))
    cars <- m$cars
    # Two cars given the same name stay apart in the chart.
    names(cars) <- make.unique(
      vapply(cars, function(x) x$name, character(1)),
      sep = " "
    )
    list(
      sweep = sweep_totals(
        cars,
        m$shared,
        m$sweep,
        scenario = m$scenario,
        band = m$band
      ),
      setting = m$sweep,
      current = m$shared[[m$sweep]],
      powertrains = vapply(m$cars, function(x) x$powertrain, character(1))
    )
  })

  output$sweep_plot <- renderPlot({
    d <- sweep_data()
    sw <- d$sweep
    req(any(!is.na(sw$total)))
    scale <- if (d$setting == "savings_rate") 100 else 1
    cars <- unique(sw$car)
    cols <- c("#4C78A8", "#F58518", "#54A24B", "#B279A2")[seq_along(cars)]
    par(mar = c(4, 6, 3, 1))
    plot(
      range(sw$value) * scale,
      range(sw$total, na.rm = TRUE),
      type = "n",
      xlab = paste0(
        sweep_settings[[d$setting]]$label,
        if (scale == 100) " (%)" else ""
      ),
      ylab = "",
      las = 1,
      yaxt = "n"
    )
    ticks <- pretty(range(sw$total, na.rm = TRUE))
    axis(2, ticks, paste0("$", format(ticks, big.mark = ",")), las = 1)
    abline(v = d$current * scale, lty = 2, col = "grey50")
    for (k in seq_along(cars)) {
      one <- sw[sw$car == cars[k], ]
      lines(one$value * scale, one$total, col = cols[k], lwd = 2)
      points(one$value * scale, one$total, col = cols[k], pch = 16)
    }
    legend(
      "top",
      cars,
      col = cols,
      lwd = 2,
      bty = "n",
      horiz = TRUE,
      inset = c(0, -0.12),
      xpd = TRUE
    )
  })

  output$sweep_summary <- renderUI({
    d <- sweep_data()
    fmt <- sweep_settings[[d$setting]]$format
    runs <- sweep_cheapest(d$sweep)
    parts <- list()
    unused <- switch(
      d$setting,
      gas_price = !any(d$powertrains %in% c("gas", "hybrid")),
      elec_price = !any(d$powertrains == "ev"),
      FALSE
    )
    if (unused) {
      parts <- c(
        parts,
        list(p(
          class = "text-muted",
          "No included car uses this price, so every line is flat."
        ))
      )
    }
    if (nrow(runs) == 1) {
      parts <- c(
        parts,
        list(p(sprintf(
          "Cheapest at every value tried (%s to %s): %s.",
          fmt(runs$from),
          fmt(runs$to),
          runs$car
        )))
      )
    } else if (nrow(runs) > 1) {
      parts <- c(
        parts,
        list(p(
          "Cheapest at the values tried (a switch happens somewhere between",
          "two of them):",
          paste0(
            paste(
              sprintf(
                "%s from %s to %s",
                runs$car,
                fmt(runs$from),
                fmt(runs$to)
              ),
              collapse = "; "
            ),
            "."
          )
        ))
      )
    }
    bad <- d$sweep[is.na(d$sweep$total), ]
    for (car in unique(bad$car)) {
      b <- bad[bad$car == car, ]
      all_values <- nrow(b) == sum(d$sweep$car == car)
      parts <- c(
        parts,
        list(p(
          class = "text-muted",
          sprintf(
            "%s is left out %s: %s.",
            car,
            if (all_values) {
              "of the chart"
            } else {
              paste("at", paste(fmt(b$value), collapse = ", "))
            },
            b$reason[1]
          )
        ))
      )
    }
    tagList(parts)
  })

  output$totals_plot <- renderPlot({
    r <- results()
    req(r)
    ok <- !is.na(r$total_value)
    req(any(ok))
    par(mar = c(4, 8, 1, 1))
    # Horizontal bars are drawn bottom-up; reverse so the first car is on top.
    barplot(
      rev(r$total_value[ok]),
      names.arg = rev(r$Car[ok]),
      horiz = TRUE,
      las = 1,
      col = "#4C78A8",
      border = NA,
      xlab = sprintf("Total cost over %s years ($)", input$yrs)
    )
  })
}

shinyApp(ui, server)
