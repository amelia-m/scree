# Where each figure the app uses comes from: one row per figure.
#
# kind:
#   source      - taken from the outside source named, at the link given.
#   unconfirmed - from an outside source we could not open ourselves (the site
#                 refused automated reading); check it before relying on it.
#   assumption  - our own choice, a convention or a simplification, with no
#                 outside source behind the value; the note says why.
#
# checked: the date the link was last opened and the figure found on the page;
# blank when we could not open it ourselves, and the note then says how the
# figure was read. A row with no link says why in the note. The app renders this table in its
# "Sources and assumptions" section; tests/testthat/test-sources.R checks that
# every source row has a link or a reason and every assumption a note.

source_row <- function(id, item, value, kind, source, url, checked, note) {
  data.frame(
    id = id,
    item = item,
    value = value,
    kind = kind,
    source = source,
    url = url,
    checked = checked,
    note = note,
    stringsAsFactors = FALSE
  )
}

cost_sources <- rbind(
  # Financing ----------------------------------------------------------------
  source_row(
    "loan_rates",
    "Loan rates by credit tier",
    "New 4.41% to 16.11%, used 6.29% to 21.62% APR",
    "source",
    "Experian, \"Average Car Loan Interest Rates by Credit Score\" (Q2 2026 data, page dated 2026-11-13)",
    "https://www.experian.com/blogs/ask-experian/average-car-loan-interest-rates-by-credit-score/",
    "2026-12-09",
    "Averages by VantageScore 4.0 tier; your own quote will differ."
  ),
  source_row(
    "rate_scenarios",
    "Conservative and generous rate scenarios",
    "Halfway to the next-worse or next-better tier",
    "assumption",
    "",
    "",
    "",
    "Our rule (Amelia, 2026-12-06), not a published range."
  ),
  source_row(
    "money_factor",
    "Lease money factor",
    "APR / 2400",
    "source",
    "Capital One, \"What is a lease money factor?\"",
    "https://www.capitalone.com/cars/learn/managing-your-money-wisely/what-is-the-lease-money-factor/1700",
    "2026-12-09",
    "An industry rule of thumb, not a lender's actual rate."
  ),
  # Depreciation -------------------------------------------------------------
  source_row(
    "dep_typical",
    "Typical depreciation band",
    "23.0% the first year, then 12.5% a year",
    "source",
    "BLS Monthly Labor Review, \"A consumption measure for automobiles\" (2024), our fit to its ages 1 to 5",
    "https://www.bls.gov/opub/mlr/2024/article/a-consumption-measure-for-automobiles.htm",
    "",
    "Link not opened by us: bls.gov refuses automated reading, so the article was read from a copy Amelia saved on 2026-12-08. The band is our fit to the article's figures, not a rate the article states."
  ),
  source_row(
    "dep_slower",
    "Slower depreciation band",
    "19.2% the first year, then 9.6% a year",
    "assumption",
    "",
    "",
    "",
    "Midpoint between the BLS fit and a fit to AutoFinder asking prices (15.4%, then 6.7%), from research/2026-12-01-depreciation.md. The note says AutoFinder's asking prices against base MSRP overstate the value kept."
  ),
  source_row(
    "dep_faster",
    "Faster depreciation band",
    "26.8% the first year, then 15.4% a year",
    "assumption",
    "",
    "",
    "",
    "Judgement: the same step beyond the BLS fit as the slower band, in the other direction. No source."
  ),
  source_row(
    "dep_basis",
    "What the resale value means",
    "Expected sale value, close to a trade-in offer",
    "assumption",
    "",
    "",
    "",
    "A private sale usually brings more. Used cars' resale is scaled to the price paid."
  ),
  source_row(
    "mileage_adjust",
    "Resale adjustment for miles",
    "$419 per 5,000 miles under 15,000 a year; $484 per 5,000 over",
    "source",
    "AAA, \"Your Driving Costs\" 2026 brochure",
    "https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf",
    "2026-12-09",
    "AAA's change in yearly depreciation at 10,000 and 20,000 miles a year, spread per mile."
  ),
  # Running costs ------------------------------------------------------------
  source_row(
    "maintenance",
    "Maintenance, repairs and tires",
    "11.10 to 12.16 cents a mile by car type (11.73 average)",
    "source",
    "AAA, \"Your Driving Costs\" 2026 brochure",
    "https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf",
    "2026-12-09",
    "AAA's figures are for new cars over 5 years and 75,000 miles."
  ),
  source_row(
    "older_repairs",
    "Extra repairs for older cars",
    "Argonne's repair curve, from the car's sixth year",
    "source",
    "Argonne National Laboratory, ANL/ESD-21/4 (2021), Eq. 3.13 and Table 3.17",
    "https://afdc.energy.gov/files/u/publication/total_cost_of_ownership_quantification.pdf",
    "2026-12-09",
    "Adding it on top of AAA from year 6 is our choice, as is reading the coefficients as steps of 1/300 a year."
  ),
  source_row(
    "repair_cpi",
    "Inflating Argonne's 2019 dollars",
    "471.387 / 296.000 (October 2026 over the 2019 average)",
    "source",
    "BLS CPI, motor vehicle maintenance and repair, series CUUR0000SETD",
    "",
    "",
    "No link: bls.gov refuses automated reading. Read from the series data page Amelia saved on 2026-12-08."
  ),
  source_row(
    "gas_price",
    "Gas price default",
    "$3.19 a gallon",
    "source",
    "EIA, Midwest (PADD 2) regular gasoline, weekly",
    "https://www.eia.gov/dnav/pet/hist/LeafHandler.ashx?n=PET&s=EMM_EPMR_PTE_R20_DPG&f=W",
    "2026-12-09",
    "$3.187 for the week of 2026-11-30. EIA has no weekly Nebraska series, so this is the regional price."
  ),
  source_row(
    "gas_growth",
    "Gas price growth",
    "2% a year, from year 2",
    "assumption",
    "",
    "",
    "",
    "Judgement, no forecast behind it."
  ),
  source_row(
    "elec_price",
    "Electricity price default",
    "$0.13 a kWh",
    "source",
    "EIA, Electric Power Monthly, Table 5.6.B (residential price by state, year to date)",
    "https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_b",
    "2026-12-10",
    "Nebraska averaged 13.03 cents from January to September 2026. A single month runs higher in summer (13.87 cents in September, Table 5.6.A). Charging on an off-peak or EV rate from your utility can cost less."
  ),
  source_row(
    "fuel_economy",
    "Fuel economy (miles per gallon, kWh per 100 miles)",
    "You enter it",
    "source",
    "fueleconomy.gov (EPA ratings)",
    "https://www.fueleconomy.gov/feg/download.shtml",
    "2026-12-09",
    "Where to look up a car's rating. The example cars' figures are made up."
  ),
  source_row(
    "insurance",
    "Insurance default",
    "$1,345 a year",
    "source",
    "NAIC, 2024 Auto Insurance Database, average premium supplement",
    "https://content.naic.org/sites/default/files/2024-adb-average-premium-supplement.pdf",
    "2026-12-09",
    "Nebraska's average combined premium, $1,345.35. Your quote is the number to use."
  ),
  source_row(
    "savings_rate",
    "Savings rate",
    "4% a year",
    "assumption",
    "",
    "",
    "",
    "Judgement: what cash not spent on the car might earn. No source."
  ),
  # Nebraska taxes and fees --------------------------------------------------
  source_row(
    "state_sales_tax",
    "Nebraska sales tax",
    "5.5%",
    "source",
    "Nebraska Department of Revenue, sales and use tax rates effective 2027-01-01",
    "https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_01-01-2027.pdf",
    "2026-12-09",
    "The rate chart for the quarter that begins 2027-01-01 (the 2026-10-01 chart's link no longer opens)."
  ),
  source_row(
    "local_sales_tax",
    "Local sales tax by city",
    "Lincoln 1.75%, Omaha 1.5%, Hastings 1.5%, Grand Island 2.0%",
    "source",
    "Nebraska Department of Revenue, sales and use tax rates effective 2027-01-01",
    "https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_01-01-2027.pdf",
    "2026-12-09",
    "Charged by the address where the car is registered (Department of Revenue Form 6 instructions, line 6: https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf). For any other city, look up its rate in the chart and choose Other city."
  ),
  source_row(
    "lease_sales_tax",
    "Sales tax on a lease",
    "Tax on each payment, and on cash paid at signing",
    "source",
    "Nebraska Department of Revenue, information guide 6-373 (leases)",
    "https://revenue.nebraska.gov/files/doc/info/6-373.pdf",
    "2026-12-09",
    "Regulation 1-019: https://revenue.nebraska.gov/sites/default/files/doc/legal/regs/1-019.pdf"
  ),
  source_row(
    "lease_tax_switches",
    "Whether trade-in equity and manufacturer lease cash are taxed",
    "Both taxed",
    "assumption",
    "",
    "",
    "",
    "The plan's recommendation, not yet confirmed (open item N5)."
  ),
  source_row(
    "rounding",
    "Rounding",
    "To the cent, halves up",
    "assumption",
    "",
    "",
    "",
    "How the Department of Revenue's Form 6 rounds is not stated; half up is our assumption."
  ),
  source_row(
    "motor_vehicle_tax",
    "Motor vehicle tax",
    "By MSRP when new, falling with the car's age",
    "source",
    "Neb. Rev. Stat. 60-3,187",
    "https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187",
    "2026-12-09",
    "How a car newer than the current model year is counted is our reading of the statute, not yet confirmed."
  ),
  source_row(
    "motor_vehicle_fee",
    "Motor vehicle fee",
    "$5, $20 or $30 by MSRP, scaled with age",
    "source",
    "Neb. Rev. Stat. 60-3,190",
    "https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190",
    "2026-12-09",
    ""
  ),
  source_row(
    "registration_fees",
    "Registration and fund fees",
    "$15 registration plus $5.50 in fund fees a year",
    "source",
    "Nebraska DMV, \"Registration Fees and Taxes\"",
    "https://dmv.nebraska.gov/node/514",
    "2026-12-09",
    "The page lists the fund fees ($0.50, $2.00, $1.50, $1.50); the $5.50 total is our sum."
  ),
  source_row(
    "alt_fuel_fee",
    "Alternative fuel fee",
    "$150 a year for an EV, $75 for a plug-in hybrid",
    "source",
    "Nebraska DMV, \"Registration Fees and Taxes\"; Neb. Rev. Stat. 60-3,191",
    "https://dmv.nebraska.gov/node/514",
    "2026-12-09",
    "Statute: https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C191"
  ),
  source_row(
    "wheel_tax_lincoln",
    "Lincoln wheel tax",
    "$74 a year",
    "source",
    "City of Lincoln, Wheel Tax page",
    "https://lincoln.ne.gov/WheelTax",
    "2026-12-09",
    ""
  ),
  source_row(
    "wheel_tax_omaha",
    "Omaha wheel tax",
    "$50 a year",
    "unconfirmed",
    "City of Omaha Finance Department wheel tax FAQ, as quoted in search results",
    "",
    "",
    "No link: the city's pages refused automated reading (2026-12-09). Check with the city or the Douglas County treasurer."
  ),
  source_row(
    "wheel_tax_hastings",
    "Hastings wheel tax",
    "$12 a year",
    "unconfirmed",
    "Lincoln Journal Star article comparing cities, as quoted in search results",
    "",
    "",
    "No link: the article refused automated reading (2026-12-09). Check with the city or the Adams County treasurer."
  ),
  source_row(
    "wheel_tax_grand_island",
    "Grand Island wheel tax",
    "None",
    "unconfirmed",
    "Platte Institute, \"Sticker shock\"",
    "https://platteinstitute.org/?p=553",
    "2026-12-09",
    "The article says voters replaced the wheel tax with a higher sales tax; the city's own code was not read."
  ),
  source_row(
    "salvage",
    "Salvage title",
    "Motor vehicle tax cut by 25%",
    "source",
    "Neb. Rev. Stat. 60-3,187(8)",
    "https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187",
    "2026-12-09",
    "The expected sale value still uses the normal depreciation bands, so it is likely too high for a salvage car."
  ),
  source_row(
    "exemption",
    "Exemption from motor vehicle tax and fee",
    "Both set to zero",
    "source",
    "Neb. Rev. Stat. 60-3,185; Nebraska Department of Veterans' Affairs",
    "https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C185",
    "2026-12-09",
    "Veterans' page: https://veterans.nebraska.gov/vehicletax"
  ),
  # Dealer and lease fees ----------------------------------------------------
  source_row(
    "doc_fee",
    "Dealer documentation fee",
    "$300",
    "assumption",
    "",
    "",
    "",
    "Judgement. No Nebraska cap was found; a crowd-sourced average was $220 and a search result gave $329, so $300 is a round figure between them."
  ),
  source_row(
    "disposition_fee",
    "Lease disposition fee",
    "$395",
    "source",
    "Stellantis Financial Services, lease-end options",
    "https://stellantis-fs.com/LeaseEndOptions",
    "2026-12-09",
    "One lender's fee, used for every lease; others differ."
  ),
  source_row(
    "overage",
    "Lease charge per mile over the allowance",
    "$0.15 a mile",
    "source",
    "Toyota Financial Services, \"What if I go over my mileage allowance?\"",
    "https://www.toyotafinancial.com/us/en/planning_tools/faq/mileage/what_if_i_go_over_my_mileage_allowance.html",
    "2026-12-09",
    "Toyota's typical rate, used for every lease; others differ."
  ),
  source_row(
    "lease_term",
    "Lease term",
    "Equal to the years you keep the car",
    "assumption",
    "",
    "",
    "",
    "A simplification for this trial."
  ),
  # Inputs -------------------------------------------------------------------
  source_row(
    "examples",
    "Example cars, years and miles",
    "Prices, MPG, down payments and so on",
    "assumption",
    "",
    "",
    "",
    "Made-up examples to show how the app works, not recommendations. Replace them with your own."
  )
)
