---
title: Car shopping cost comparer
stage: cairn
kind: gear
started: 2026-12-01
updated: 2026-12-01
status: Plan drafted, scope decided and background research done 2026-12-01; no code yet.
next: Decide the platform and the other open threads, then build the v0 cost engine with tests.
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
- **EV tax credit:** the federal Clean Vehicle Credit ended for purchases after 2025-09-30, so the "EV tax credits" line in the plan likely goes.
- **Depreciation curve:** the first-drop-then-steady form fits published age data within about a point over five years; it overstates losses past about year 7.
- **Data feeds:** EPA fuel economy and NHTSA vPIC are free, keyless and callable from a web page; FRED, EIA and MarketCheck need keys, and FRED and MarketCheck forbid caching, which bears on the platform choice.
- **Rates:** Experian's quarterly table by credit tier (new and used) is the best published tier source; the Federal Reserve series covers new cars only.

## Where it stands

Plan drafted 2026-12-01; scope decisions recorded above the same day; background research done the same day.
No code yet.

## Open threads

Each is Amelia's decision unless it says otherwise.
The research note named in brackets has the evidence.

**Platform and accounts**

- **Platform.** Recommendation: a static web page (plain JavaScript, or R with Shiny compiled to run in the browser via Shinylive) so it can be hosted on GitHub Pages and land in the website's "fun" section.
  The research sharpens the trade-off: EPA and NHTSA lookups work from a static page, but the MarketCheck key, the FRED key (FRED sends no browser-access header) and an EIA key would need a small proxy, or the app ships those values as a dated settings table refreshed by hand.
  The alternative is a regular Shiny app, which can hold keys on its server, but needs hosting to share.
- **MarketCheck free tier.** Whether the 500 free calls a month cover the listing-search and price-prediction endpoints is still unconfirmed in its documentation; only signing up would show it, and that is an account with a third party. [depreciation]
  Amelia, 2026-12-02: set up a free account and find out; the steps are on `TODO.md`.
- **EIA key.** Register for one (free; visible if used in a static page), or keep gas and electricity prices in a dated settings table. [running costs]
- **Fed rate.** Pull it through FRED on a server, with FRED's required notice, or hand-refresh a dated value from the Federal Reserve's G.19 release. [running costs]

**Financing** [financing]

- How to map Experian's tier averages to conservative / typical / generous: the next-worse tier, the user's own tier and the next-better tier, or a fixed spread around the user's tier.
- Whether the app decides new-rate or used-rate eligibility by a default rule (model year, never titled, mileage cap; lenders differ) or asks the user.
- Whether to add a used-car age surcharge, given that only one lender's rate sheet was read.
- Whether to show the NCUA credit-union-versus-bank comparison while its latest quarter is 2025 Q4.
- Whether the Federal Reserve option uses the 60-month or 72-month series, or the one matching the user's term; and what used-car adder to apply, since the Fed has no used series.
- How often to refresh the tier table (quarterly by hand is suggested).
- Whether to model a dealer marking up the loan rate above the lender's rate.

**Leasing** [leasing]

- Whether to ship a fallback residual value band at all, since only a secondary source gives a current range.
- Whether lease money factor scenarios come from the loan APR scenarios divided by 2400, or by hand entry.
- Used-car leases (0.26% of used purchases): hand entry only in v1, or left out.
- Whether any of these belong in the model (not researched): early termination charges, security deposits, open-end leases, lease transfers, gap coverage, excess wear charges, and a dealer marking up the money factor.
- How lessors' residual values relate to the depreciation curve (residuals are a lessor's forecast, may be wholesale, and may be propped up by manufacturer support). [leasing, depreciation]

**Nebraska** [Nebraska taxes and fees]

- How often to refresh the local sales tax rates: quarterly from the Department of Revenue's rate file, or yearly by hand.
- Whether to model leases where the lessor has elected to pay tax up front and build it into the price, or always assume tax on each payment.
- Wheel taxes: include cities beyond Lincoln (Omaha's amount is not yet confirmed from a primary source), or leave it as a user input with a city default.
- Whether credit for tax paid in another state matters.
- Two lease questions need the Department of Revenue: whether trading in an owned car reduces tax on a new lease, and whether a manufacturer-paid cap cost reduction is taxed. Sending that question is Amelia's call.
- Whether the plan's "EV tax credits where they apply" line stays, given the federal credit ended for purchases after 2025-09-30.
- Whether disabled-veteran and salvage-title reductions to the motor vehicle tax become inputs.

**Depreciation** [depreciation]

- Which price the defaults describe: trade-in, private-party sale or dealer asking price (sources differ by up to 20 points at five years largely because of this); and, if asking price, how large a reduction turns it into an expected sale value (no source found).
- Whether the curve gets a third parameter, a slower rate after a break age, for 7 to 10 year holding periods.
- Which slower / typical / faster band to adopt for the overall default.
- How to fill sedan and luxury segment defaults (no single-source percentage found).
- How often to refresh the defaults table (AAA publishes each September; iSeeCars data runs March to February).
- Whether depreciation is shown in nominal or inflation-adjusted terms.

**Running costs** [running costs]

- How maintenance rises with age and mileage: no current primary source gives a curve; ship a labelled assumption, ask the user, or research further.
- Which insurance figure to show as a hint (Nebraska average expenditure, Nebraska average premium, AAA national full coverage), or none.
- Whether a public EV charging price source is needed (only home electricity was researched).
- Whether tires stay inside maintenance, as AAA counts them, or get their own line.

Each research note's "Unverified" section lists claims still to check, each with the check that would settle it; those are research to-dos, not decisions.

## Sources (web search, 2026-12-01)

Search results, mostly not opened; listed so the claims above can be traced.

- [MarketCheck: KBB API alternative](https://developers.marketcheck.com/use-cases/kbb-api-alternative) (read)
- [VinAudit Market Values API](https://www.vinaudit.com/vehicle-market-value-api)
- [Vincario vehicle market value](https://vincario.com/vehicle-market-value/)
- [Vehicle Databases market value API](https://vehicledatabases.com/api/vehicle-market-value)
- [Kelley Blue Book business solutions](https://b2b.kbb.com/industry-solutions)
- [Edmunds Developer Network](https://developer.edmunds.com)
