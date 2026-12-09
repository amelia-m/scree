---
title: Car shopping cost comparer
stage: cairn
kind: gear
started: 2026-12-01
updated: 2026-12-09
status: v0 cost engine in R with totals and comparisons, 2026-12-06; no interface yet.
next: Fill the CPI ratio, add break-even miles, then decide delivery (Shinylive checks) and build the v1 interface.
tags: [cars, personal-finance, loans, leasing, depreciation, calculator]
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

Compare 2 to 4 candidate cars, new or used, bought or leased, on **total cost** over the period you expect to keep them.
Show how much the answer depends on things you do not know yet: the loan rate you will actually be offered, gas prices, how fast the car loses value, and how much you drive.

The headline outputs:

- Total cost over the holding period, and cost per month and per mile.
- Monthly payment and total interest (or, for a lease, total lease charges).
- Expected resale value at the end (buying only).
- A breakdown: depreciation, financing, fuel, insurance, maintenance, taxes and fees.
- How the ranking of the cars changes across rate scenarios (conservative, typical, generous).

## Decisions

Made by Amelia on 2026-12-01:

- **New and used** are both in v1.
- **Leasing** is in.
- **Rate defaults:** offer every option: a published credit-tier table, the Federal Reserve average plus or minus a range, and hand entry.
- **Depreciation defaults:** automate as far as possible, with hand entry as the fallback (see "Depreciation" below for what that can mean).
- **Taxes and fees:** start with Nebraska only.
- **Repo:** stays in Scree for now (Amelia, 2026-12-02: "stay for now").
- **Gas price default:** EIA's weekly Midwest (PADD 2) regular gasoline price, since EIA has no weekly Nebraska series (Amelia, 2026-12-02: "better than nothing").
  How it gets into the app (an EIA key or a dated value refreshed by hand) is still the open "EIA key" thread.
- **Engine language:** R, for now (Amelia, 2026-12-05: "write it in R for now"); delivery and hosting still open.
- **Defaults for totals and comparisons** (Amelia, 2026-12-06: "Y 1-9"): loan scenarios from the user's Experian tier, halfway to the neighbouring tiers; lease money factors from those APRs / 2400 unless quoted; depreciation defaults mean expected sale value near trade-in, with the BLS fit as typical (0.230, 0.125), slower (0.192, 0.096) and faster (0.268, 0.154); mileage adjustment linear around 15,000 miles a year at AAA 2026's 8.4 and 9.7 cents a mile; maintenance from AAA 2026 cents per mile plus Argonne's age term from year 6, brought from 2019 dollars by the CPI for motor vehicle maintenance and repair; a cash purchase's opportunity cost at a user-entered savings rate, default 4% (judgement, no source).
- **Engine conventions:** the four the fixtures assume (Amelia, 2026-12-05: "keep all four"): loan interest monthly at APR/12 rounded to cents with the last payment absorbing rounding; used-car depreciation scaled to the price paid; log-linear least squares with price new known; gas price growth from year 2.

## The cost model

Everything is computed per car, per year, over a holding period of N years, then summed.
Buying and leasing are compared over the same period.

### Purchase and fees

- Price (negotiated, not MSRP), minus incentives or rebates, plus sales tax, title, registration and dealer fees.
- Trade-in value, and whether the tax applies to the price net of the trade-in.
- Used cars add model year, current mileage and the seller type (dealer or private), which changes fees and possibly tax.
- **Nebraska first.**
  The state and local sales tax rates, how a trade-in is treated, and the yearly motor vehicle tax and registration fees (which depend on the car's value and age) all need to be read from Nebraska DMV and Department of Revenue sources before they are coded.
  None of these have been checked yet; nothing is hard-coded from memory.
  Keep them in one settings table so another state can be added later.

### Financing (the scenario piece)

- Inputs: down payment, loan term in months, and **three APRs**: conservative, typical, generous.
- Standard amortized payment: `payment = P * r / (1 - (1 + r)^-n)`, where `P` is the amount financed, `r` the monthly rate and `n` the number of months.
- Outputs per scenario: monthly payment, total interest, and the loan balance at any month (needed to see whether you are underwater when you sell).
- **Rate sources, all offered, user picks one:**
  1. A credit-tier table (pick your tier, get a conservative / typical / generous range), from a published source to be found and cited.
  2. The Federal Reserve's average auto loan rate (G.19, also on FRED) plus or minus a spread the user sets.
  3. Hand entry of all three rates (for example, from actual pre-approvals).
- Used-car loans usually carry higher rates than new; the tier table and spread need separate new and used values.
- Support 0% or promotional APR versus a cash rebate: a common dealer either/or that is easy to get wrong by eye.
- Optional: cash purchase, with the **opportunity cost** of the cash (what it would have earned at a savings rate the user enters).
  The same opportunity cost applies to the down payment.

### Leasing

- Inputs: capitalized cost (negotiated price) and cap cost reductions, residual value (as a percent of MSRP), money factor (or the equivalent APR: `APR = money factor * 2400`), term, yearly mileage allowance, the charge per mile over, and acquisition and disposition fees.
- Monthly payment = depreciation charge `(cap cost - residual) / term` plus rent charge `(cap cost + residual) * money factor`, plus tax.
- How Nebraska taxes a lease (on the monthly payment or up front) is to be checked, not assumed.
- Projected mileage overage cost, from the user's miles per year.
- The money factor gets the same conservative / typical / generous treatment as loan APRs.
- **Buy versus lease over the same period**: for a 3-year lease, compare against buying and selling at 3 years, and against buying and keeping longer.

### Depreciation

- Model value as a first-year drop followed by a steady yearly rate: `value_t = price * (1 - d1) * (1 - d)^(t - 1)`, with a mileage adjustment.
- A used car starts partway down the curve, at its current age and mileage.
- The cost of depreciation over the holding period is purchase price minus expected resale value.
- Every rate gets a slower / typical / faster band, like the loan rates, and the app shows where the numbers came from.

**Is there a free API?** Not a clean one.
What a web search on 2026-12-01 found (provider pages not all read; see the sources at the end):

- Kelley Blue Book, Edmunds, NADA and Black Book sell values to businesses; no free, self-serve valuation API turned up for any of them.
  Not confirmed on each provider's developer portal.
- **MarketCheck** has a free tier: 500 calls a month, 5 per second, a 100-mile search radius (read from its pricing page on 2026-12-01).
  It has a price-prediction endpoint and a search of active listings that can return price and mileage statistics by year, make and model.
  **Not confirmed:** whether the free tier includes the price-prediction endpoint or the past-listings search.
  Its terms require the key to stay confidential and forbid persistent caching of results, which means it needs a small server-side proxy (not a key in browser JavaScript) and the app cannot build up a stored table from it.
- Other paid services (VinAudit, Vincario, Vehicle Databases) offer valuation APIs; free tiers, if any, unconfirmed.
- **NHTSA vPIC** is free with no sign-up, but only decodes a VIN into year, make, model and trim: useful for filling the car in, not for value.

**Automation plan, in order of preference:**

1. **Fit the curve from live listings (MarketCheck).**
   For the chosen make and model, look up the median asking price and mileage of listings at each model year going back about 8 years, then fit `d1`, `d` and the mileage adjustment.
   Roughly 8 calls per car, so 500 a month covers personal use.
   Needs the proxy and the free-tier check above.
2. **Semi-automated hand entry.**
   The user types in asking prices for the same model at a few ages, from any listing site, and the app fits the curve the same way.
   This is the fallback that works with no API, and it is the same fitting code as option 1.
3. **Segment defaults.**
   A small table of typical first-year and yearly depreciation by vehicle segment (compact car, midsize SUV, pickup, EV and so on), built by hand from published sources and cited, used when neither option above has run.
4. **Plain hand entry** of `d1` and `d`.

### Fuel or energy

- Gas and hybrids: `miles per year / combined MPG * price per gallon`.
- Electric: `miles per year * kWh per 100 miles / 100 * price per kWh`, with a home versus public charging split.
- Plug-in hybrids: a share of miles on electricity.
- MPG and EV efficiency filled from the EPA's public fuel economy data where possible; always editable.
- Gas price also gets a low / typical / high setting, optionally rising a set percent per year.
- Optional city/highway mix, using the separate city and highway MPG figures.

### Everything else

- Insurance per year (user entered; quotes vary too much to estimate well).
- Maintenance and repairs, rising with age and mileage (so used cars cost more here); tires.
- Optional: extended warranty, and EV tax credits where they apply.

### Comparisons worth building in

- **Break-even miles:** how many miles a year before the more efficient car pays back its higher price.
- **Rate sensitivity:** how many APR points it takes to flip the ranking of two cars.
- **Holding period:** total and per-year cost if you keep the car 3, 5, 7 or 10 years.
- **Underwater check:** the months in which the loan balance exceeds the car's value.
- **Buy versus lease** for the same car.
- **New versus nearly new:** the same model new and 2 to 3 years old.

## Proposed build phases

1. **v0: cost engine.**
   Pure functions for the loan, lease, depreciation (including curve fitting from price points), fuel and the totals, with tests on hand-checked examples: an amortization schedule checked against a known calculator result, a 0% loan, a cash purchase, a lease payment checked by hand, a curve fit on made-up price points with known `d1` and `d`, a one-year holding period.
   Nebraska taxes and fees in a settings table once they are sourced.
   No interface.
2. **v1: comparison interface.**
   Enter 2 to 4 cars side by side, each new or used, bought or leased; scenario toggles for rate, gas price and depreciation; a stacked bar of the cost breakdown and a table of the headline numbers.
   Depreciation by semi-automated hand entry or segment defaults.
3. **v2: lookups.**
   VIN decode (NHTSA vPIC), MPG from EPA data, Federal Reserve average rate, and the MarketCheck listing-based depreciation fit if its free tier allows it.
   Every looked-up value stays editable.
4. **v3: sensitivity views.**
   Break-even miles, a rate-versus-total-cost chart for each car, holding-period curves, buy versus lease.

## Data sources to check

Not opened or verified unless marked.

- EPA / DOE fuel economy data (fueleconomy.gov): vehicle MPG and EV efficiency as downloadable files and a web service.
- US Energy Information Administration weekly retail gasoline prices (Midwest region figures for Nebraska).
- Federal Reserve consumer credit release (G.19): average new-car loan rates at commercial banks; also on FRED.
- A published credit-tier auto loan rate table, for the tier option.
- Nebraska DMV and Department of Revenue: sales tax on vehicles, lease taxation, motor vehicle tax and registration fees.
- [MarketCheck pricing](https://developers.marketcheck.com/pricing) and [terms](https://developers.marketcheck.com/terms): read 2026-12-01 (free tier limits and the key and caching clauses above).
  The endpoint reference pages, which may say what the free tier covers, were not read.
- NHTSA vPIC VIN decoder.
- Published average depreciation by segment, for the defaults table.

## Research (2026-12-01)

Five background research notes, one per topic, are in [`research/`](research/): [financing](research/2026-12-01-financing.md), [leasing](research/2026-12-01-leasing.md), [Nebraska taxes and fees](research/2026-12-01-nebraska-taxes-fees.md), [depreciation](research/2026-12-01-depreciation.md), and [running costs and data feeds](research/2026-12-01-running-costs-data.md).
Each fact cites a page the research agent opened, with its date; each note also lists what it could not confirm ("Unverified") and what was blocked.
How they were checked: two randomly chosen citations per note were opened again and matched; every Nebraska tax and fee figure was checked against a fresh raw download of its statute or Department page (50 matched, 2 were wrong and are corrected in the note, 2 were already labelled as inference or snippet).
They are research, not decisions: nothing in them is in the model above until Amelia picks it.

What changes the plan, in short:

- **Lease formula:** the depreciation and rent charges use the *adjusted* cap cost (negotiated price minus cap cost reductions), not the negotiated price; the Federal Reserve's sample lease form gives a worked example for a v0 test.
- **Nebraska:** sales tax is 5.5% state plus the registration city's rate (for example Omaha 7.0%, Lincoln 7.25% in total), on price minus trade-in minus any manufacturer rebate assigned to the dealer at sale; leases are taxed on each payment and on amounts due at signing, and a buyout is taxed as a sale.
  The yearly motor vehicle tax and fee come from statutory tables keyed to MSRP when new and model-year age, reaching zero tax at year 14; EVs pay $150 a year more, plug-in hybrids $75.
- **EV tax credit:** the federal Clean Vehicle Credit ended for vehicles acquired after 2025-09-30 (the IRS's wording; corrected 2026-12-05 from "purchases after"), so the "EV tax credits" line in the plan likely goes.
- **Depreciation curve:** the first-drop-then-steady form fits published age data within about a point over five years; it overstates losses past about year 7.
- **Data feeds:** EPA fuel economy and NHTSA vPIC are free, keyless and callable from a web page; FRED, EIA and MarketCheck need keys, and FRED and MarketCheck forbid caching, which bears on the platform choice.
- **Rates:** Experian's quarterly table by credit tier (new and used) is the best published tier source; the Federal Reserve series covers new cars only.

## Follow-up work (2026-12-02)

Six more agents worked on what needed no decision; their outputs are in [`research/`](research/) and [`fixtures/`](fixtures/).

- **Verification passes** on the five notes: [financing and leasing](research/2026-12-02-verify-financing-leasing.md), [Nebraska](research/2026-12-02-verify-nebraska.md), [depreciation and running costs](research/2026-12-02-verify-depreciation-running.md).
  They settled many "Unverified" items and list corrections under "Corrections to existing notes"; the corrections were folded into the original notes' text on 2026-12-04, each marked "corrected 2026-12-02" or "Follow-up 2026-12-02" beside the old wording's place.
- **[Gap research](research/2026-12-02-gap-research.md):** a maintenance-by-age model (Argonne, 2021), the dealer-versus-private price gap (a 2019 working paper), Nebraska public charging prices (AAA state average $0.367 per kWh on 2026-12-02), and Nebraska gas price sources (AAA daily, the state energy office weekly and monthly; no API for either).
- **[Platform memo](research/2026-12-02-platform-memo.md):** recommends a static page built with R and Shinylive, with slow-moving values in a dated settings table; the main cost is a first load of roughly 21 to 69 MB of packages depending on charting choices. The decision stays Amelia's.
- **[Test fixtures](fixtures/fixtures.md):** 32 worked cases in `fixtures/fixtures.json` that a JavaScript or R test suite can load (loans, the Federal Reserve sample lease, money factor, Nebraska sales tax and yearly fees, depreciation and curve fitting, fuel); each formula group includes a case that fails on a named common mistake. Check with `python3 -I make_fixtures.py check` in that folder.

How they were checked: two random citations per file re-opened and matched; every figure in the Nebraska pass checked against fresh raw downloads (62 of 63 matched; the one page-number slip is corrected); the fixture script run independently, three cases recomputed by hand, and the checker fed a wrong value to confirm it fails.

**Options review (2026-12-05).** Three agents recommended an option for every open thread below and an order of next steps; nothing is decided.
Start with the [summary](research/2026-12-05-options-review-summary.md): only five threads block the v0 cost engine (the engine's language and the four fixture conventions), and each has a ready default.

## Where it stands

Plan drafted 2026-12-01; scope decisions recorded above the same day; background research done the same day.
Verification, gap research, a platform memo and test fixtures done 2026-12-02.
Options review done 2026-12-05; engine language (R, for now) and the four engine conventions decided the same day.

**v0 cost engine (2026-12-06).**
Plain R functions in [`R/`](R/), one file per formula group: `loan.R`, `lease.R`, `nebraska.R`, `depreciation.R`, `fuel.R`, and `money.R` for rounding to cents.
Every value is an input; the Nebraska tables are dated settings at the top of `nebraska.R`.
Tests in [`tests/testthat/`](tests/testthat/) read the 32 fixtures and check each expected output within its tolerance, plus a negative test for each named common mistake; run them from this folder with `Rscript tests/run-tests.R` (base R, testthat and jsonlite).
On 2026-12-06 they passed (286 checks, R 4.3.3 in a cloud session), and three planted mistakes (the $5 fee scaled by age, rent on the adjusted cap cost alone, gas growth from year 1) each failed the test that names them.
**Totals and comparisons (2026-12-06).**
Added `settings.R` (dated defaults: Experian Q2 2026 tiers, depreciation bands, AAA 2026 mileage and maintenance figures, Argonne repair coefficients, a 4% savings rate), `scenarios.R` (conservative / typical / generous APRs and money factors), `maintenance.R`, the mileage adjustment in `depreciation.R`, and `totals.R` (total cost of buying with cash or a loan, or leasing, with per-month and per-mile figures and an underwater flag).
Forgone interest at the savings rate applies to everything paid toward the car (up front and each payment, compounded monthly), so a loan costs more than cash whenever its rate is above the savings rate; running costs are left out of it, being the same however the car is paid for.
[`examples/compare-example.R`](examples/compare-example.R) runs one made-up car through cash, a loan and a lease under every rate scenario and depreciation band; `Rscript examples/compare-example.R`.
Tests: 459 checks pass (2026-12-09, `Rscript tests/run-tests.R`), including hand-derived totals (worked independently in Python, `tests/derivations/expected_totals.py`), the Federal Reserve sample lease reproducing Regulation M's published total of payments ($16,368.12), and a 0% financing versus $3,000 rebate case.
Two gaps: the CPI ratio that brings Argonne's 2019 repair costs to today is not set (the BLS API refused an agent on 2026-12-06), so maintenance stops with a message for holding periods reaching the car's sixth year; and Argonne's printed coefficients disagree with its stated step (0.0167 + 0.00333 is not the printed 0.020), so the code uses the exact form, year / 300, which matches every printed value.
Not yet: break-even miles, used-car totals from the curve's middle, the interface.
The code is formatted with Air (0.13.0, 2026-12-06); `air format --check .` from the repository root reports no changes.

## Open threads

Each is Amelia's decision unless it says otherwise.
Amelia answered every remaining thread on 2026-12-06 to 2026-12-09 ([answers](research/2026-12-09-open-questions-answers.md)); the threads below stay listed until each follow-up in `TODO.md` is done.
The research note named in brackets has the evidence.

**Platform and accounts**

- **Platform.** Recommendation: a static web page (plain JavaScript, or R with Shiny compiled to run in the browser via Shinylive) so it can be hosted on GitHub Pages and land in the website's "fun" section.
  Settled 2026-12-05, first half only: the engine is written in R for now (Amelia: "write it in R for now"); how the app is delivered and hosted (Shinylive static page or a regular Shiny app) is still open, after the three Shinylive checks.
  The research sharpens the trade-off: EPA and NHTSA lookups work from a static page, but the MarketCheck key, the FRED key (FRED sends no browser-access header) and an EIA key would need a small proxy, or the app ships those values as a dated settings table refreshed by hand.
  For the EIA key only, the platform memo adds a third route: a scheduled GitHub Actions build holds the key as a repository secret and refreshes a dated price file for the page, so no proxy is needed; in a public repository GitHub disables scheduled workflows after 60 days without activity.
  It does not fit MarketCheck or FRED, whose terms forbid storing or caching results.
  The alternative is a regular Shiny app, which can hold keys on its server, but needs hosting to share.
- **MarketCheck free tier.** Whether the 500 free calls a month cover the listing-search and price-prediction endpoints is still unconfirmed in its documentation; only signing up would show it, and that is an account with a third party. [depreciation]
  Amelia, 2026-12-02: set up a free account and find out; the steps are on `TODO.md`.
- **EIA key.** Register for one (free; visible if used in a static page), or keep gas and electricity prices in a dated settings table. [running costs]
- **Fed rate.** Pull it through FRED on a server, with FRED's required notice, or hand-refresh a dated value from the Federal Reserve's G.19 release. [running costs]
- Whether a first load of tens of megabytes (Shinylive) is acceptable for the website's "fun" section. [platform memo]
- Whether an agent runs three cheap Shinylive checks in `_scratch` before the platform decision: a minimal export loading the needed packages, a cold-load timing, and one `download.file()` call each to EPA and vPIC. [platform memo]
- Whether to add a scheduled GitHub Actions build that refreshes EIA prices with the key as a repository secret (scheduled workflows stop after 60 days without activity in a public repository). [platform memo]
- MarketCheck terms: whether a stored curve fitted from its results counts as a "derivative database" (section 5.1.4), and whether a public page may spend Amelia's quota through a proxy at all, on which host (another account). [platform memo]
- Whether a Posit account (shinyapps.io or Connect Cloud) is acceptable if a regular Shiny app is chosen. [platform memo]
- How to handle vPIC's conflicting limits (its FAQ says no daily limit, its About page mentions quotas): a client-side throttle or its standalone database. [verify depreciation and running]
- Not researched, to research if wanted: self-hosted Shiny Server, other static and proxy hosts, and JavaScript chart libraries and their sizes. [platform memo]
- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): R installed in the cloud session (Amelia, 2026-12-06: "Install r here"). v0 is plain sourced R files (the session's choice, not one Amelia stated).

**Financing** [financing]

- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): typical = the user's own Experian tier; conservative and generous halfway to the next-worse and next-better tier (the one available gap mirrored at the end tiers); every value editable.
- Whether the app decides new-rate or used-rate eligibility by a default rule (model year, never titled, mileage cap; lenders differ) or asks the user.
- Whether to add a used-car age surcharge, given that only one lender's rate sheet was read.
- Whether to show the NCUA credit-union-versus-bank comparison while its latest quarter is 2025 Q4.
- Whether the Federal Reserve option uses the 60-month or 72-month series, or the one matching the user's term; and what used-car adder to apply, since the Fed has no used series.
- How often to refresh the tier table (quarterly by hand is suggested).
- Whether to model a dealer marking up the loan rate above the lender's rate (the mechanism is now sourced from the CFPB; no typical size is, so it would be a hand-entered spread with no default). State caps on markup were not researched.
- Whether certified pre-owned stays "used" for rates by default (one credit union may discount CPO by 0.25%, unconfirmed).
- For the used-car age surcharge thread: Cobalt's sheet, the only example, has an arithmetic error in its own loan example and overlapping row labels.

**Leasing** [leasing]

- Lease fee defaults: drop $475 (it is Ford's balloon-loan fee, not a lease fee), keep $395 as the default disposition fee (Stellantis; GM Chevrolet 2025 "up to $395"), and add Hyundai's $400 (2018 document).
- Whether to ship a fallback residual value band at all, since only a secondary source gives a current range.
- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): money factor scenarios are the loan APR scenarios divided by 2400 by default, overridden by a quoted money factor or APR.
- Used-car leases (0.26% of used purchases): hand entry only in v1, or left out.
- Whether any of these belong in the model (not researched): early termination charges, security deposits, open-end leases, lease transfers, gap coverage, excess wear charges, and a dealer marking up the money factor.
- How lessors' residual values relate to the depreciation curve (residuals are a lessor's forecast, may be wholesale, and may be propped up by manufacturer support). [leasing, depreciation]

**Nebraska** [Nebraska taxes and fees]

- How often to refresh the local sales tax rates: quarterly from the Department of Revenue's rate file, or yearly by hand.
- Whether to model leases where the lessor has elected to pay tax up front and build it into the price, or always assume tax on each payment.
- Wheel taxes: include cities beyond Lincoln (Omaha's amount is not yet confirmed from a primary source), or leave it as a user input with a city default.
- Whether credit for tax paid in another state matters.
- Two lease questions need the Department of Revenue: whether trading in an owned car reduces tax on a new lease, and whether a manufacturer-paid cap cost reduction is taxed. Sending that question is Amelia's call.
- Whether the app credits back unexpired months of tax and fees when a car is sold or traded mid-period (Nebraska refunds them; it can be most of a year's motor vehicle tax).
- Whether to model the one-plate option ($50 a year extra through 2028), probably out of scope.
- How to label the "MSRP when new" input: the statute means base MSRP with standard equipment, without options or destination, which users may not have to hand; and whether to warn near band edges.
- Whether Amelia opens the Douglas County Treasurer page (refused agents) and Lincoln code 3.20.230 (script-only) herself, to settle Omaha's wheel tax and Lincoln's non-car rates.
- Whether the plan's "EV tax credits where they apply" line stays, given the federal credit ended for vehicles acquired after 2025-09-30.
- How a car newer than the current model year is taxed after its second registration period: v0 applies 95% only in period 2 (60-3,187(6)) and the first-year fee through period 6 (60-3,190(9)), then the ordinary age tables by period number; whether the schedule should instead shift by one period was not read in the statutes. Check: the full text of both subsections, or the DMV estimator; then add fixtures for period 3 and period 7. Raised by the 2026-12-06 code review. [Nebraska taxes and fees]
- Whether disabled-veteran and salvage-title reductions to the motor vehicle tax become inputs (LB650 widened the disabled-veteran exemption from 2026, which may change this call).

**Depreciation** [depreciation]

- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): the depreciation defaults describe expected sale value, close to a trade-in offer; curves from asking prices get a user-set haircut.
- Whether the curve gets a third parameter, a slower rate after a break age, for 7 to 10 year holding periods.
- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): typical = BLS ages 1 to 5 fit (d1 0.230, d 0.125); slower (0.192, 0.096); faster (0.268, 0.154, judgement).
- How to fill sedan and luxury segment defaults (no single-source percentage found).
- How often to refresh the defaults table (AAA publishes each September; iSeeCars data runs March to February).
- Whether depreciation is shown in nominal or inflation-adjusted terms.
- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): AAA 2026, about 8.4 cents a mile below and 9.7 above 15,000 miles a year, editable.
- Segment defaults from AAA's 2025 nine categories (hybrid and EV separate) or its 2026 seven.
- Whether to apply a dealer-versus-private price adjustment (Biglaiser and others, Pennsylvania 2007 to 2014: dealer prices up to about 30% above private at age 6) or leave it as a user input; and whether to research the trade-in gap further. [gap research]
- Whether Amelia opens or saves pages that refused agents: the BLS Monthly Labor Review article on auto depreciation, Kelley Blue Book's EV and condition pages, and forcar.org.
- What number goes in the asking-to-sale haircut, if one is used (only unchecked snippets seen: about 7% for one Edmunds model, "15% or 20%" from Autotrader). [options review]
- Whether to research Storchmann (2004) and the BEA's auto depreciation profile further, for the third-parameter question.

**Running costs** [running costs]

- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): AAA 2026 cents per mile by category as the base, plus Argonne's repair-by-age term from year 6; no fleet high band.
- Which insurance figure to show as a hint (Nebraska average expenditure, Nebraska average premium, AAA national full coverage), or none.
- Public charging default: AAA's Nebraska all-public average ($0.367 per kWh) or a DC fast figure ($0.41 to $0.43 at peak); whether to show a home and public split by default; and how the price gets in (a dated hand-refreshed value needs no key). [gap research]
- Whether to add a Nebraska gas figure (AAA daily or the state energy office) alongside the EIA Midwest default, as a dated value or scraped at build time; and whether automated reading of AAA's pages is acceptable at all (no terms found, all rights reserved). [gap research]
- Whether tires stay inside maintenance, as AAA counts them, or get their own line.
- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): the CPI for motor vehicle maintenance and repair brings Argonne's 2019 dollars to today.
- The default share of EV charging done in public (no source; set from expected use). [options review]

**Engine conventions** [fixtures]

- Settled 2026-12-05: loan interest monthly at APR/12 rounded to cents, with the last payment absorbing rounding (Amelia: "keep all four").
- Settled 2026-12-05: used-car depreciation scales the curve to the price actually paid (Amelia: "keep all four").
- Settled 2026-12-05: curve fitting by log-linear least squares with price new known (Amelia: "keep all four").
- Settled 2026-12-05: gas price growth starts after year 1 (Amelia: "keep all four").
- Settled 2026-12-06 (Amelia, 2026-12-06: "Y 1-9"): linear in cents per mile around 15,000 miles a year.
- Mileage baseline: the mileage adjustment is measured from AAA's 15,000 miles a year, but the typical depreciation band is the BLS fit, whose implied yearly mileage is not known; if BLS cars average nearer 12,000, a 12,000-mile driver's value bonus (about $754 over 3 years) is partly counted twice. Check: the BLS Monthly Labor Review article's data description, then match the baseline or note the gap. Raised by the 2026-12-06 code review. [depreciation]
- Whether the fixtures keep the EPA cross-checks, whose published figures are dated 2026-12-02.
- To do when v0 is built (not a decision): add fixtures for the cases outside this set, including a cash purchase with opportunity cost, a one-year holding period, 0% versus rebate, per-mile and per-month totals, break-even miles, the underwater check, insurance and maintenance lines, wheel tax and one-time fees, the mileage adjustment once its form is chosen, and Nebraska lease tax once the Department of Revenue questions are settled.

Each research note's "Unverified" section lists claims still to check, each with the check that would settle it; those are research to-dos, not decisions.

## Sources (web search, 2026-12-01)

Search results, mostly not opened; listed so the claims above can be traced.

- [MarketCheck: KBB API alternative](https://developers.marketcheck.com/use-cases/kbb-api-alternative) (read)
- [VinAudit Market Values API](https://www.vinaudit.com/vehicle-market-value-api)
- [Vincario vehicle market value](https://vincario.com/vehicle-market-value/)
- [Vehicle Databases market value API](https://vehicledatabases.com/api/vehicle-market-value)
- [Kelley Blue Book business solutions](https://b2b.kbb.com/industry-solutions)
- [Edmunds Developer Network](https://developer.edmunds.com)
