---
title: Car shopping cost comparer
stage: cairn
kind: gear
started: 2026-12-01
updated: 2026-12-01
status: Plan drafted; no code yet.
next: Settle the open questions below (platform first), then build the v0 cost engine with tests.
tags: [cars, personal-finance, loans, depreciation, calculator]
links:
  repo:
  marginalia: []
  published:
---

# Car shopping cost comparer

## What sparked it

Sticker price and monthly payment are the two numbers a dealer wants you to look at, and neither one says what a car actually costs to own.
A cheaper car with worse gas mileage, faster depreciation or a worse loan rate can cost more over the years you keep it.

## The question / the problem

Compare 2 to 4 candidate cars on **total cost of ownership** over the period you expect to keep them, and show how much the answer depends on things you do not know yet: the loan rate you will actually be offered, gas prices, how fast the car loses value, and how much you drive.

The headline outputs:

- Total cost over the holding period, and cost per month and per mile.
- Monthly payment and total interest paid.
- Expected resale value at the end.
- A breakdown: depreciation, financing, fuel, insurance, maintenance, taxes and fees.
- How the ranking of the cars changes across rate scenarios (conservative, typical, generous).

## The cost model

Everything is computed per car, per year, over a holding period of N years, then summed.

### Purchase and fees

- Price (negotiated, not MSRP), minus incentives or rebates, plus sales tax, title, registration and dealer fees.
- Trade-in value, and whether the state taxes the price net of the trade-in (some do, some do not: a setting, not a hard-coded rule).

### Financing (the scenario piece)

- Inputs: down payment, loan term in months, and **three APRs**: conservative, typical, generous.
- Standard amortized payment: `payment = P * r / (1 - (1 + r)^-n)`, where `P` is the amount financed, `r` the monthly rate and `n` the number of months.
- Outputs per scenario: monthly payment, total interest, and the loan balance at any month (needed to see whether you are underwater when you sell).
- Rate defaults come from a credit tier the user picks, with the range editable.
  The tier-to-rate table is a placeholder until it is sourced (see open threads).
- Support 0% or promotional APR versus a cash rebate: a common dealer either/or that is easy to get wrong by eye.
- Optional: cash purchase, with the **opportunity cost** of the cash (what it would have earned at a savings rate the user enters).
  The same opportunity cost applies to the down payment.

### Depreciation

- Model value as a first-year drop followed by a steady yearly rate: `value_t = price * (1 - d1) * (1 - d)^(t - 1)`.
- `d1` and `d` default by vehicle segment (and new versus used), with a slower / typical / faster band, like the rates.
- The cost of depreciation over the holding period is purchase price minus expected resale value.
- Used cars start partway down the curve, which is most of why they are cheaper to own.
- The default rates are assumptions until sourced, and the app says so on screen.

### Fuel or energy

- Gas and hybrids: `miles per year / combined MPG * price per gallon`.
- Electric: `miles per year * kWh per 100 miles / 100 * price per kWh`, with a home versus public charging split.
- Plug-in hybrids: a share of miles on electricity.
- Gas price also gets a low / typical / high setting, optionally rising a set percent per year.
- Optional city/highway mix, using the separate city and highway MPG figures.

### Everything else

- Insurance per year (user entered; quotes vary too much to estimate well).
- Maintenance and repairs, rising with age; tires.
- Annual registration or property tax, which in some states depends on the car's value.
- Optional: extended warranty, and EV tax credits where they apply.

### Comparisons worth building in

- **Break-even miles:** how many miles a year before the more efficient car pays back its higher price.
- **Rate sensitivity:** how many APR points it takes to flip the ranking of two cars.
- **Holding period:** total and per-year cost if you keep the car 3, 5, 7 or 10 years.
- **Underwater check:** the months in which the loan balance exceeds the car's value.

## Proposed build phases

1. **v0: cost engine.**
   Pure functions for the loan, depreciation, fuel and the totals, with tests on hand-checked examples (an amortization table checked against a known calculator result, a 0% loan, a cash purchase, a one-year holding period).
   No interface.
2. **v1: comparison interface.**
   Enter 2 to 4 cars side by side; scenario toggles for rate, gas price and depreciation; a stacked bar of the cost breakdown and a table of the headline numbers.
3. **v2: lookups.**
   Fill MPG from the EPA's public fuel economy data by year, make and model; optionally fill current average gas prices and published average auto loan rates.
   Every looked-up value stays editable.
4. **v3: sensitivity views.**
   Break-even miles, a rate-versus-total-cost chart for each car, and holding-period curves.

## Data sources to check

None of these have been opened or verified yet; each needs checking before it is relied on or linked.

- EPA / DOE fuel economy data (fueleconomy.gov), which publishes vehicle MPG and EV efficiency as downloadable files and a web service.
- US Energy Information Administration weekly retail gasoline prices.
- Federal Reserve consumer credit release (G.19), which reports average new-car loan rates at commercial banks; also available through FRED.
- Depreciation: published average depreciation by segment and model from car pricing and research sites.
  Likely no clean free API; may end up as a small hand-built table with sources cited.

## Where it stands

Plan drafted 2026-12-01.
No code yet.

## Open threads

- **Platform.** Recommendation: a static web page (plain JavaScript, or R with Shiny compiled to run in the browser via Shinylive) so it can be hosted on GitHub Pages and land in the website's "fun" section with no server.
  The alternative is a regular Shiny app, which is quicker to write in R but needs a server to share.
  Amelia to choose.
- **Scope of v1.** New cars only, or new and used from the start? Used adds a starting age and mileage and a different depreciation curve.
- **Leasing.** In or out? It is a different cost model (residual value, money factor, mileage caps), so the plan above leaves it out until decided.
- **Rate defaults.** Where the conservative / typical / generous APR defaults come from: a credit-tier table from a published source, the Federal Reserve average plus or minus a spread, or user entry only.
- **Depreciation defaults.** Accept a segment-level table with cited sources, or require the user to enter the rates.
- **Location.** Sales tax, fees and registration vary by state: support one state (Amelia's) first, or a state picker.
- **Does this graduate to its own repo** when it becomes a trail, or stay in Scree?
