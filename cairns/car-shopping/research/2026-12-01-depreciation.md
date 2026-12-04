# Research: depreciation (topic 4)

> **Follow-up, 2026-12-02:** a verification pass settled some of this note's "Unverified" items and lists corrections to it in [2026-12-02-verify-depreciation-running.md](2026-12-02-verify-depreciation-running.md), under "Corrections to existing notes", and a new answer in [2026-12-02-gap-research.md](2026-12-02-gap-research.md).
> Those corrections were folded into the text below on 2026-12-04, each marked "corrected 2026-12-02" or "Follow-up 2026-12-02"; the source files keep the full evidence.

Car shopping cost comparer, background research under task contract v1.0 (2026-12-01).
Researched 2026-12-01 by a Claude Code research agent (Claude Opus 5.5) with WebSearch and WebFetch.
All sources accessed 2026-12-01.

## Summary

Published averages put five-year depreciation of a new car between about 35% and 56% of its original price, depending on source, method and price basis, and the sources do not agree closely enough to average.
The largest primary-style dataset found is BLS research on the Consumer Expenditure Interview Survey (1996 Q2 to 2022 Q1): 23.9% in the first year, then roughly 11% to 14% a year through age 6, slowing to 5% to 10% after that.
The proposed curve form `value_t = price * (1 - d1) * (1 - d)^(t - 1)` fits every age series found much better than a single constant rate (errors under 1 percentage point over ages 1 to 5, against 3 to 4 points for a pure constant rate), but over 11 years the BLS data shows the yearly rate itself slowing, so a long holding period needs either a third parameter or a capped horizon.
By segment, iSeeCars (950,000 five-year-old cars sold March 2025 to February 2026) gives five-year depreciation of 41.8% overall, 34.2% trucks, 35.4% hybrids, 44.9% SUVs and 57.2% EVs; luxury has no segment average, but luxury models fill most of its 25 worst-depreciating list.
AAA's 2025 study, at 5 years and 75,000 miles, gives depreciation in dollars by category (from $2,629 a year for small sedans to $6,041 for half-ton pickups) and a mileage adjustment worth about 7 to 9 cents per mile above or below 15,000 miles a year.
Mileage acts as a slope rather than a cliff in 2026 listing data, and wholesale prices also show small left-digit drops at round 10,000-mile odometer readings.
No source gave a usable percentage gap between condition grades; condition is best left as a user adjustment.
MarketCheck's own documentation lists the free tier as 500 calls a month at 5 per second with a 100-mile radius and "Not included: Access to 3rd Party API's", but does not say which first-party endpoints (price prediction, active search with price statistics, 90-day past listings) the free key may call; that remains unconfirmed without signing up.
MarketCheck's price-prediction endpoint needs a VIN, mileage, dealer type and location, so it values one specific used car and cannot by itself value a new car's future resale.

## Findings

### Typical first-year and yearly depreciation, overall

- BLS chart "Annual depreciation rates by automobile age" gives a depreciation rate for new automobiles of 23.9% at age 0 (the first year), 11.3% at age 1, 10.8% at age 2, 14.0% at age 3, 13.7% at age 4, 13.1% at age 5, 11.4% at age 6, 8.7% at age 7, 9.9% at age 8, 6.9% at age 9, 4.9% at age 10 and 10.3% at 11 and over; average depreciation 12.1% for new automobiles and 10.3% for used ([BLS, Monthly Labor Review 2024 chart data, data 1996 Q2 to 2022 Q1](https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm)).
  The chart's note gives the date range; the parent article was not found (see Blocked or unread).
  Chained, these rates leave 76.1% of value after 1 year, 44.7% after 5 and 25.1% after 11 (my arithmetic from the chart values).
- The BLS method compares "purchase prices of the same vehicles at different ages" in the Consumer Expenditure Interview Survey ([BLS, A consumption measure for motor vehicles, Caleb Cho, presented 2021-09-22, page modified 2021-11-10](https://www.bls.gov/cex/a-consumption-measure-for-motor-vehicles.htm)).
- Kelley Blue Book says most vehicles lose "about 20% or more" in the first year, "about 30% over the first 2 years", then "8-12% each year after that"; the same page says both "about 55%" and "about 60%" of the purchase price is shed within five years ([KBB, car depreciation, undated](https://www.kbb.com/car-depreciation)).
  Secondary (a seller of valuations, not a statistical agency); the page contradicts itself on the five-year figure.
- Experian gives 16% in year 1, 12% in year 2, 11% in year 3, 9% in year 4 and 7% in year 5, leaving 45% after five years, with the table credited to Kelley Blue Book ([Experian, Ben Luthi, 2025-05-20](https://www.experian.com/blogs/ask-experian/how-much-do-cars-depreciate-per-year/)).
  Secondary; its first-year figure (16%) conflicts with KBB's own page (about 20% or more).
- AutoFinder's analysis of 1,769,621 dealer-advertised used listings (prices as of 2026-10-01) gives median advertised price as a share of original base MSRP of 85.3% at age 1, 79.0% at age 2, 72.3% at age 3, 68.1% at age 4 and 64.8% at age 5 ([AutoFinder, published 2026-10-06, updated 2026-10-07](https://autofinder.com/articles/trade-in-market-and-vehicle-depreciation-data-2026)).
  Secondary; it measures asking prices against base MSRP without options or destination, which overstates retention.
- AAA's 2025 Your Driving Costs puts depreciation at "$4,334 loss in value/year", "Based on the difference between new-vehicle purchase price & estimated trade-in value at the end of five years & 75,000 miles", with a sales-weighted average MSRP of $38,938 ([AAA fact sheet, September 2025](https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf)).
  That is about 55.7% of MSRP over five years (my arithmetic: 5 x $4,334 / $38,938).
- AAA's 2026 release says "Vehicles lost a weighted average of $4,422 per year from price of purchase to resale" and "The sales-weighted average MSRP of new vehicles this year is $39,376" ([AAA Mountain West Group press release, 2026-09-15](https://mwg.aaa.com/news/press-release/september-15-2026)).
  AAA's 2026 study is over five years and 75,000 miles ([AAA fact sheet 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf)), and AAA's national release says "Methodology updates make this year's results not directly comparable with last year's estimate", because 2026 folds EVs and hybrids into the standard categories ([AAA newsroom, 2026-09-15](https://newsroom.aaa.com/2026/09/aaa-new-vehicle-ownership-costs-hit-12863-annually/)) (corrected 2026-12-02, [verify file](2026-12-02-verify-depreciation-running.md); was snippet only).
  On the same basis as 2025, that is 56.2% of MSRP over five years (5 x $4,422 / $39,376).
- iSeeCars reports average five-year depreciation of 41.8% in its 2026 study (950,000 five-year-old cars sold March 2025 to February 2026, MSRPs inflation-adjusted to 2026 dollars, depreciation modelled as the difference between average MSRP and average used asking price), against 45.6% in 2025, 38.8% in 2023 and 49.6% in 2019 ([iSeeCars, cars that hold their value study, undated, data to February 2026](https://www.iseecars.com/cars-that-hold-their-value-study)).
  Secondary (a listings site); the page has no publication date.
- **Conflict, not averaged:** five-year depreciation is 41.8% (iSeeCars 2026, asking price against inflation-adjusted MSRP), 35.2% (AutoFinder 2026, asking price against base MSRP), about 55% (Experian and KBB), about 55.7% (AAA 2025, trade-in against purchase price) and 55.3% (BLS 1996 to 2022, same-vehicle purchase prices).
  The spread follows the price basis: asking retail prices give lower depreciation than trade-in values, and inflation adjustment of MSRP raises the measured loss.
  Which basis the app uses decides which figure is right for it (see Deferred and open questions).

### Depreciation by segment (car, SUV, pickup, luxury, EV, hybrid)

- iSeeCars five-year depreciation by segment, columns 2019, 2023, 2025, 2026: Overall 49.6%, 38.8%, 45.6%, 41.8%; Hybrids 56.7%, 37.4%, 40.7%, 35.4%; EVs 67.1%, 49.1%, 58.8%, 57.2%; SUVs 51.6%, 41.2%, 48.9%, 44.9%; Trucks 42.7%, 34.8%, 40.4%, 34.2% ([iSeeCars, undated, data to February 2026](https://www.iseecars.com/cars-that-hold-their-value-study)).
- The same page gives size-class averages for SUVs: small SUVs 41.7%, midsize SUVs 47.0%, large SUVs 52.1% ([iSeeCars](https://www.iseecars.com/cars-that-hold-their-value-study)).
- Luxury: no segment average on the iSeeCars page; its 25 highest-depreciation models include the Land Rover Range Rover (61.7%), BMW 7 Series (61.6%), Audi A8 L (57.6%) and Cadillac Escalade ESV (57.0%), while the Lexus RC (26.6%) and Mercedes-Benz G-Class (34.0%) depreciate less than average ([iSeeCars](https://www.iseecars.com/cars-that-hold-their-value-study)).
  A luxury segment average: not found (searched "iSeeCars 2026 luxury car depreciation five year average sedans"; the iSeeCars luxury resale pages were not opened).
- Cars (sedans): no iSeeCars segment average; listed examples are the Honda Civic 22.9%, Toyota Corolla 27.6% and Honda Accord 30.5% ([iSeeCars](https://www.iseecars.com/cars-that-hold-their-value-study)).
- AutoFinder, three-year-old vehicles, advertised price against base MSRP: sedan 76.6%, pickup 76.1%, SUV 69.7%, minivan 57.3%; gas 73.7%, electric 53.6% ([AutoFinder, 2026-10-06](https://autofinder.com/articles/trade-in-market-and-vehicle-depreciation-data-2026)).
  Secondary; the sedan-above-SUV order conflicts with neither iSeeCars nor AAA directly, since neither gives a sedan average in percent.
- AAA 2025 depreciation per year at 15,000 miles a year, five top-selling models per category: small sedan $2,629; medium sedan $3,462; subcompact SUV $3,293; compact SUV (FWD) $3,554; medium SUV (4WD) $4,760; midsize pickup $4,004; half-ton crew-cab pickup $6,041; hybrid $3,472; electric $4,513; weighted average $4,334 ([AAA brochure, September 2025](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf)).
  The brochure gives no category prices, so these cannot be turned into percentages from this source.
- AAA 2025 notes electric is "highest for depreciation" and hybrid is "third lowest in maintenance costs and depreciation" ([AAA fact sheet, September 2025](https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf)).
- AAA 2026 says "EV medium sedans depreciating twice as much as gas-powered models" ([AAA press release, 2026-09-15](https://mwg.aaa.com/news/press-release/september-15-2026)).
- EV trend: Cox Automotive's Manheim index for October 2026 shows the EV index "up 6.6% year over year", with "strength among EVs and Compact Cars partially offset by Luxury, Pickups and SUVs that continue to trend down" ([Cox Automotive, 2026-11-06](https://www.coxautoinc.com/insights/manheim-used-vehicle-value-index-october-2026-trends/)).
  This is a wholesale price trend, not a depreciation-by-age figure, but it means EV depreciation defaults taken from 2025 and earlier data may be too steep for cars bought now.
- EV first-year depreciation in the US: not found in an opened source (searched "electric vehicle depreciation first year percent 2025 Cox Automotive or Recurrent used EV prices"; results were UK and European figures or multi-year US figures).

### How mileage and condition shift value

- AAA 2025 adjusts depreciation for mileage away from 15,000 miles a year: at 10,000 miles a year the weighted average falls by $380 a year, and at 20,000 it rises by $442 a year, "averaged over 5 years"; category adjustments range from -$349 (small sedan) to -$409 (half-ton pickup) and +$403 to +$474 ([AAA brochure, September 2025](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf)).
  Per mile that is about 7.6 cents below 15,000 and 8.8 cents above (my arithmetic: $380 / 5,000 and $442 / 5,000).
- AutoFinder found no consistent price cliff at 50,000, 75,000 or 100,000 miles (differences of 0.8% to 6.9% across 15 comparisons), and for four-year-old vehicles median prices fell about $300 to $1,400 per 10,000 miles; "it behaved more like a slope than a trapdoor" ([AutoFinder, 2026-10-06](https://autofinder.com/articles/trade-in-market-and-vehicle-depreciation-data-2026)).
- Lacetera, Pope and Sydnor, using over 22 million wholesale used-car transactions, find sharp price drops at 10,000-mile odometer thresholds and smaller ones at 1,000-mile thresholds, which they attribute to left-digit bias ([NBER Working Paper 17030, May 2011](https://www.nber.org/papers/w17030)).
  The non-technical summary on that page says cars at 79,900 to 79,999 miles sell for "approximately $210 more" than those just past 80,000; the dollar figure comes from the summary, not the abstract.
  Old data (wholesale auctions January 2002 to September 2008; paper May 2011); drops are about $150 to $200 at 10,000-mile thresholds and about $20 at 1,000-mile thresholds ([NBER w17030 PDF](https://www.nber.org/system/files/working_papers/w17030/w17030.pdf); corrected 2026-12-02, [verify file](2026-12-02-verify-depreciation-running.md)); it bears on whether the app should model mileage as smooth (it can) and on a buyer tip, not on the default.
- Condition: Kelley Blue Book values used cars at four condition levels (Fair, Good, Very Good, Excellent) (snippet only, not opened; kbb.com refused the verify agent).
  KBB's value definitions call the Private Party Value "an 'as is' value that does not include any warranties", and say the trade-in value assumes "an accurate appraisal of condition" and "will likely be less than" the Private Party Value ([KBB B2B definitions](https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values)) (corrected 2026-12-02, [verify file](2026-12-02-verify-depreciation-running.md); the note had put "as is" on the trade-in value).
  A percentage difference between condition grades: not found (searched "Kelley Blue Book condition excellent very good good fair price difference percent trade-in value").

### Does a first-drop-then-constant-rate curve fit, or is there a better simple form?

Fitted by least squares on log value (my own calculation, script in the session scratchpad, not kept), on the published series above:

| Series (ages fitted) | Fitted d1 | Fitted d | RMSE, two-parameter | Pure constant rate g | RMSE, constant rate |
|---|---|---|---|---|---|
| AutoFinder 2026, ages 1 to 5 | 0.154 | 0.067 | 0.8 pts | 0.092 | 3.4 pts |
| BLS 1996 to 2022, ages 1 to 5 | 0.230 | 0.125 | 0.7 pts | 0.155 | 4.2 pts |
| BLS 1996 to 2022, ages 1 to 11 | 0.264 | 0.110 | 1.7 pts | 0.132 | 5.2 pts |
| Experian/KBB 2025, ages 1 to 5 | 0.161 | 0.146 | 0.3 pts | 0.150 | 0.6 pts |

RMSE is in percentage points of original price.

- The two-parameter form fits all four series to within 1 point over ages 1 to 5.
- A single constant rate fits the Experian/KBB rule of thumb nearly as well, because that table's year-1 loss is only slightly above its later losses; it fits the two measured datasets (BLS, AutoFinder) badly.
- Over 11 years the BLS rates slow after age 6 (8.7%, 9.9%, 6.9%, 4.9%), so the two-parameter fit underpredicts value at ages 10 and 11 by 0.7 and 2.2 points and overpredicts ages 6 to 8.
  A third parameter (a lower rate after a break age, say 7) or a floor would track this; for holding periods of 5 years or less the two-parameter form is enough.
- No peer-reviewed comparison of functional forms for US car depreciation was opened; the search found only consumer sources and a Whitman College working paper not opened (see Blocked or unread).
- A BLS presentation by Cho compares constant geometric with non-parametric depreciation (snippet only, not opened; listed under Blocked or unread).

Implied yearly rate `d` from the iSeeCars 2026 five-year figures, if `d1` is fixed (my arithmetic: `d = 1 - (R5 / (1 - d1))^(1/4)`, with R5 the five-year retention):

| iSeeCars segment | 5-year depreciation | d if d1 = 0.16 | d if d1 = 0.20 | pure constant rate |
|---|---|---|---|---|
| Overall | 41.8% | 0.088 | 0.076 | 0.103 |
| Hybrids | 35.4% | 0.064 | 0.052 | 0.084 |
| EVs | 57.2% | 0.155 | 0.145 | 0.156 |
| SUVs | 44.9% | 0.100 | 0.089 | 0.112 |
| Trucks | 34.2% | 0.059 | 0.048 | 0.080 |

The iSeeCars study gives only the five-year point, so it cannot separate `d1` from `d`; the `d1` values here are assumptions borrowed from the Experian/KBB (0.16) and KBB (about 0.20) first-year figures.

### Published sources usable for a cited defaults table

- **BLS age profile** ([chart data](https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm)): government, same-vehicle purchase prices, all ages to 11+, but no segments and data ending 2022 Q1.
  Best source for the curve's shape.
- **iSeeCars five-year study** ([page](https://www.iseecars.com/cars-that-hold-their-value-study)): segment figures (overall, hybrid, EV, SUV, truck, SUV size classes) and model lists, current (data to February 2026), repeated yearly; secondary and undated, five-year point only.
- **AAA Your Driving Costs** ([2025 brochure](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf)): nine categories including hybrid and EV, dollars per year over 5 years and 75,000 miles, with a mileage adjustment; yearly since 1950 per AAA; data from Vincentric LLC by a proprietary method ([fact sheet](https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf)).
  The [2026 brochure](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf) gives seven categories (EVs and hybrids folded in, with a separate EV, gas and hybrid comparison for four categories) and a mileage adjustment of $419 below and $484 above 15,000 miles a year (weighted average) (corrected 2026-12-02, [verify file](2026-12-02-verify-depreciation-running.md); the table is there under running-costs item 8).
- **AutoFinder 2026** ([article](https://autofinder.com/articles/trade-in-market-and-vehicle-depreciation-data-2026)): ages 1 to 5 and body-style and fuel splits at age 3; secondary, one snapshot.
- **Cox Automotive Manheim index** ([October 2026](https://www.coxautoinc.com/insights/manheim-used-vehicle-value-index-october-2026-trends/)): monthly wholesale trend by segment; useful to show direction, not for a defaults table.

### MarketCheck endpoints and the free tier, from MarketCheck's own documentation

- Pricing page, Free plan: "$0/mo", "500 Calls Per Month", "5 Calls Per Second", "100 Mile Radius Restriction", "Not included: Access to 3rd Party API's", "calls stop at the cap until the next month", "Free has no per-call charges" ([MarketCheck developer pricing, undated, read 2026-12-01](https://developers.marketcheck.com/pricing)).
  It does not list which endpoints the Free plan includes.
- Quota and rate limits page: Sandbox 25,000 calls "(sandbox host only)" at 5 RPS; Free 500 calls at 5 RPS; Basic 5,000 calls at 5 RPS; Standard and Enterprise pay-per-use; no per-plan endpoint list ([MarketCheck docs, quota and rate limits, undated](https://docs.marketcheck.com/docs/get-started/api/quota-and-rate-limits)).
- The US cars API index lists third-party integrations as AutoRecalls, VINData (AAMVA reports) and the CarsXE plate decoder; the price prediction (`/v2/predict/car/us/marketcheck_price`), active search (`/v2/search/car/active`), past 90 days search (`/v2/search/car/recents`), sales statistics (`/v2/sales/car`), sold vehicles summary and history by VIN are listed under MarketCheck's own sections, and no plan requirement is stated for any of them ([MarketCheck docs, US cars API, undated](https://docs.marketcheck.com/docs/api/cars)).
  Inference, not confirmed: since the only stated Free exclusion is third-party APIs, the first-party endpoints may be callable on a free key; the docs do not say so.
- Price prediction: three tiers, Base `/v2/predict/car/us/marketcheck_price`, Premium `.../comparables` ("Base features + 1,000 recent comparables") and Premium Plus `.../comparables/decode`; required inputs are `vin`, `miles`, `dealer_type` (`franchise` or `independent`) and `zip` or `city` and `state`; "Each tier has different pricing structures and feature availability"; a 403 means "Access denied to resource or tier" ([MarketCheck docs, MarketCheck Price, undated](https://docs.marketcheck.com/docs/api/cars/market-insights/marketcheck-price)).
- Active search: filters by `year`, `make`, `model` and `miles_range`; `stats` returns "aggregate statistics (mean, max, min, count)" and the response also gives median and percentiles; "The upper limit of the radius parameter depends on your subscription package" and "Your subscription package limits the total number of results you can paginate through" ([MarketCheck docs, inventory search, undated](https://docs.marketcheck.com/docs/api/cars/inventory/inventory-search)).
- Past inventory: `/v2/search/car/recents` "searches dealer listings from the last 90 days in the US and Canada that are no longer active", supports `stats`, and "Maximum allowed radius is smaller of 100 miles or your subscription's maximum radius"; only one of `facets`, `stats` or `range_facets` per request ([MarketCheck docs, past inventory search, undated](https://docs.marketcheck.com/docs/api/cars/inventory/past-inventory-search)).

## Implications for the app

1. **Keep the two-parameter curve as the default form** (Findings: curve fit table).
   It fits the BLS and AutoFinder series within 1 point over 5 years, where a single rate misses by 3 to 4 points.
   For holding periods past about 7 years, add an optional third parameter: a later yearly rate `d_late` from a break age (BLS shows rates falling to 5% to 10% after age 6), or warn that the curve is extrapolating.
2. **Default overall curve, typical band:** `d1` about 0.16 to 0.23 and `d` about 0.07 to 0.125, depending on which source is chosen (Findings: curve fit table).
   Suggested band, for Amelia to set: slower = AutoFinder fit (0.154, 0.067), typical = midpoint, faster = BLS ages 1 to 5 fit (0.230, 0.125).
   The two bound a realistic range and both are cited; Experian/KBB (0.161, 0.146) sits inside on 5-year retention.
3. **Segment defaults table:** use the iSeeCars 2026 five-year figures for hybrid, EV, SUV (and small, midsize, large SUV) and truck, with `d1` held from the overall curve and `d` solved to hit the five-year point (Findings: implied `d` table).
   Car (sedan) and luxury have no iSeeCars segment average; options are AAA dollar figures converted with a user price, AutoFinder's three-year body-style ratios, or leaving them to the overall curve with a note.
4. **State the price basis in the app.** The sources differ because they measure trade-in, asking retail or transaction prices; resale at the end of a holding period is usually a trade-in or private sale, so an asking-price curve (iSeeCars, AutoFinder, MarketCheck listings) overstates what the owner gets.
   Add an input or a fixed haircut for "asking to trade-in"; no source found gives its size (see Deferred and open questions).
5. **Mileage adjustment:** model it linearly, about 7.6 to 8.8 cents per mile away from 15,000 miles a year as a default from AAA 2025 (Findings: mileage), editable.
   Follow-up 2026-12-02: the AAA 2026 equivalent is about 8.4 to 9.7 cents per mile ($419 and $484 over 5,000 miles; [verify file](2026-12-02-verify-depreciation-running.md)).
   AutoFinder's "slope, not a trapdoor" finding supports linear over stepped.
   The README's formula needs the reference mileage stated (AAA uses 15,000 a year).
6. **Condition:** no cited default exists; offer a user percentage adjustment, default 0 (Findings: condition).
7. **EV band should be wide and flagged as moving:** iSeeCars EVs 57.2% at five years, but Cox shows EV wholesale prices up 6.6% year over year in October 2026 (Findings: segments).
8. **MarketCheck automation (plan option 1):**
   - Fitting from listings uses active search (`/v2/search/car/active`) or the 90-day past search (`/v2/search/car/recents`) with `year`, `make`, `model` and `stats=price,miles`, one call per model year: about 8 calls per car, as the README assumes.
     The median and percentiles in the stats response give the typical band directly.
   - The 100-mile radius cap on Free means listings come from near the user's ZIP, which suits a Nebraska buyer but gives thin samples for rare models.
   - Price prediction (`marketcheck_price`) needs a VIN and current miles, so it fits the used car being considered (its starting value), not the future resale of a new car.
   - Whether either works on a free key is not stated in the docs; the cheapest settlement is signing up and calling each endpoint once (Amelia's call, already an open thread).
   - Listings are asking prices, so item 4 applies.
9. **Show sources per value**, as the README already plans: each default row carries source name, data period and price basis.

## Unverified

- Settled 2026-12-02 (verify item 1; finding corrected above): AAA's 2026 study uses 5 years and 75,000 miles and AAA warned it is not comparable with 2025: seen in search snippets only; settle by opening the 2026 AAA fact sheet or brochure (not found on newsroom.aaa.com in search) or the [Jalopnik](https://www.jalopnik.com/2304519/aaa-costs-how-much-own-car-2026/) or [carriermanagement](https://www.carriermanagement.com/news/2026/09/15/291952.htm) coverage.
- AAA 2026 small sedans depreciate "$2,745 per year": snippet only; settle with the 2026 AAA brochure.
  Follow-up 2026-12-02 (item 2): settled from the 2026 brochure; all seven categories range from $2,745 (small sedan) to $6,248 (half-ton pickup), weighted average $4,422.
- KBB says EVs drop "35%-40%" in the first year: snippet only, not on the KBB depreciation page opened; settle by finding and opening the KBB EV depreciation page.
  Follow-up 2026-12-02 (item 3): still open; both KBB pages returned 403.
- The 1,000-mile threshold drops and the $150 to $200 per 10,000-mile threshold figures in Lacetera, Pope and Sydnor: the dollar range came from a snippet of the full paper; settle by opening the NBER PDF.
  Follow-up 2026-12-02 (item 4): settled from the full paper; finding corrected above.
- A rule of thumb of about 0.5% to 1% of value per 1,000 miles (forcar.org 0.562%, UK sites 1%): snippet only, secondary and partly UK; settle by opening forcar.org and checking its method.
  Follow-up 2026-12-02 (item 5): still open; forcar.org returned 403.
  AAA 2026's mileage adjustment is a primary alternative in dollars.
- KBB's four condition grades and the as-is trade-in assumption: snippet only (Follow-up 2026-12-02, item 6: the as-is part was wrong and is corrected above; the four grades are still snippet only); settle by opening [KBB values FAQ](https://kbb.com/faq/values/) and [KBB dealer definitions](https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values).
- MarketCheck's first-party endpoints are callable on a free key: inference from the single stated exclusion; settle by signing up (Amelia's decision) or asking MarketCheck support.
  Follow-up 2026-12-02 (item 7): still open; Amelia decided 2026-12-02 to set up a free account (TODO.md).
- Interpretation of the BLS chart's "age 0" row as depreciation over the first year of ownership: inferred from the column label "Depreciation rate for new automobiles"; settle by reading the parent Monthly Labor Review article.
  Follow-up 2026-12-02 (item 8): still open; bls.gov returned 403.
  A search snippet says the article reports 23.9% "for age 0" as the steepest first-year drop (not opened).
- Corrected 2026-12-02 ([verify file](2026-12-02-verify-depreciation-running.md), item 9): BEA does not use a geometric rate for autos: it uses an empirical profile from new-car prices and NADA wholesale trade-in prices ([BEA Fixed Assets 1925-97 methodology, 2003](https://www.bea.gov/sites/default/files/methodologies/Fixed-Assets-1925-97.pdf); [BEA depreciation rates table, 2013](https://apps.bea.gov/national/pdf/BEA_depreciation_rates.pdf), footnote 12); that profile is for a cohort, not one car's resale curve.
  Wykoff (1970, Review of Economics and Statistics 52(2)) and Storchmann (2004, Transportation 31(4)) exist; their findings were not read.
  (Was, from memory: "that BEA uses a geometric rate for consumer autos in its fixed asset accounts".)

## Blocked or unread

- https://edmunds.com/about/press/edmunds-report-reveals-a-car-with-100000-miles-is-more-valuable-than-shoppers-think.html returned HTTP 403; it may have had US mileage-band price differences for the mileage adjustment. Not retried.
- The BLS Monthly Labor Review 2024 article behind the chart: not found by search; it holds the method and the meaning of each age row. Try the MLR 2024 archive on bls.gov.
- https://www.bls.gov/cex/cho_consumption_symposium.pdf and https://www.bls.gov/cex/research_papers/pdf/cho-smith-flow-of-services-from-owned-vehicles-in-consumer-expenditure-interview-surveys.pdf: not opened; they compare constant geometric with non-parametric depreciation, directly on the curve-form question.
- https://www.nber.org/system/files/working_papers/w17030/w17030.pdf: full paper not opened; dollar sizes of mileage-threshold drops (opened by the verify pass 2026-12-02).
- https://whitman.edu/documents/academics/majors/economics/Working%20Paper%20Contents/WP_01.pdf: not opened; vintage-price depreciation schedules.
- https://www.bea.gov/sites/default/files/papers/Sliker%20Windstar%20Depreciation%20WP.pdf: not opened; BEA working paper on van depreciation from auction data.
- https://www.iseecars.com/resale-value/luxury-cars and https://www.iseecars.com/resale-value/sedans: not opened; may give luxury and sedan averages.
- Cox Automotive Q2 and Q3 2026 Manheim call decks (for example https://www.coxautoinc.com/wp-content/uploads/2026/07/Q2-2026-Manheim-Used-Vehicle-Value-Index-Call-Presentation.pdf): not opened; may show retention by age and segment.
- https://developers.marketcheck.com/terms: not reopened (the README records it as read 2026-12-01).
  Follow-up 2026-12-02: re-read in raw text by the [platform memo](2026-12-02-platform-memo.md) (page "Last updated Oct 20, 2026"); it confirms the key-secrecy and no-caching points and adds that a "CDN cache" and any "derivative database" are also prohibited (sections 5.1.4 and 7.1).
- Black Book, J.D. Power (NADA) and Edmunds residual or depreciation publications: not searched beyond the above.

## Deferred and open questions

- **Which price basis should the depreciation defaults use: trade-in, private-party sale or dealer asking price?** The sources differ by up to 20 points at five years largely because of this. Amelia decides; it also affects how MarketCheck listing medians are used.
- **How large a haircut converts an asking-price curve to an expected trade-in or private-sale value?** Not researched; no source found.
  Follow-up 2026-12-02 ([gap research](2026-12-02-gap-research.md)): partly found; dealer transaction prices exceeded private-party prices for observationally identical cars by $3,500 to $4,000 at age 6 (about 29% to 33% of the dealer price) and by a ratio of about 2 at age 10 (Pennsylvania, 2007 to 2014; [Biglaiser, Li, Murry and Zhou 2019](https://economics.sas.upenn.edu/system/files/2019-04/S19_IO_Murry.pdf)); no primary source found for the trade-in to private-party gap or for asking versus transaction price. Amelia decides whether to research it further or leave it as a user input.
- **Should the curve get a third parameter (a slower rate after a break age) for holding periods of 7 to 10 years?** The README lists 7 and 10 years as comparison horizons and the BLS data slows after age 6. Amelia decides.
- **Which band to adopt as slower, typical and faster for the overall default** (Implications item 2 is a suggestion only). Amelia decides.
- **Sedan and luxury segment defaults:** no percentage average was found from a single source. Amelia decides whether to fill them from AAA dollars, AutoFinder ratios, a further search of iSeeCars resale pages, or leave them to the overall curve.
- **Whether to sign up for a MarketCheck free key to test which endpoints work.** Already an open thread in the README; Amelia's call.
- **Refresh cadence for the defaults table:** iSeeCars and AAA publish yearly (AAA in September, iSeeCars data runs March to February); Amelia decides how often to refresh.
- **Inflation adjustment:** iSeeCars adjusts MSRP for inflation, others do not; whether the app's depreciation is nominal or real was not decided. Amelia decides, possibly with the financing topic (opportunity cost uses nominal rates).

## For other topics

- Topic 5 (running costs): AAA 2025 fuel assumptions were regular gas at $3.151 a gallon over the 12 months to May 2025 and EV charging at 16.7 cents per kWh; maintenance, repair and tires 11.04 cents a mile; full-coverage insurance $1,694 a year, with per-category figures in the [AAA 2025 brochure](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf).
- Topic 1 (financing): AAA's finance cost assumes "a 5-year loan, with 15% down, at the national average interest rate" ([AAA 2025 fact sheet](https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf)).
- Topic 1 (financing): MarketCheck lists OEM incentive search endpoints (`/v2/search/car/incentive/oem`, `/v2/search/car/incentive/{make}/{zip}`) that could feed 0% APR versus rebate offers ([MarketCheck US cars API](https://docs.marketcheck.com/docs/api/cars)); free-tier access unconfirmed.
- Topic 2 (leasing): Cox Automotive's quarterly Manheim decks discuss three-year-old lease residuals and EV residuals rising faster than other fuel types (snippet only, not opened).
- Topic 3 (Nebraska taxes and fees): AAA's national average license, registration and taxes is $813 a year, not Nebraska-specific ([AAA 2025 fact sheet](https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf)).

## Sources

All accessed 2026-12-01.

- https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm
- https://www.bls.gov/cex/a-consumption-measure-for-motor-vehicles.htm
- https://www.kbb.com/car-depreciation
- https://www.experian.com/blogs/ask-experian/how-much-do-cars-depreciate-per-year/
- https://autofinder.com/articles/trade-in-market-and-vehicle-depreciation-data-2026
- https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf
- https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf
- https://mwg.aaa.com/news/press-release/september-15-2026
- https://www.kbb.com/car-news/aaa-hybrids-come-out-on-top-in-2026-ownership-cost-study/ (opened; no depreciation by category, so not cited in Findings)
- https://www.iseecars.com/cars-that-hold-their-value-study
- https://www.coxautoinc.com/insights/manheim-used-vehicle-value-index-october-2026-trends/
- https://www.nber.org/papers/w17030
- https://developers.marketcheck.com/pricing
- https://docs.marketcheck.com/docs/get-started/api/quota-and-rate-limits
- https://docs.marketcheck.com/docs/api/cars
- https://docs.marketcheck.com/docs/api/cars/market-insights/marketcheck-price
- https://docs.marketcheck.com/docs/api/cars/inventory/inventory-search
- https://docs.marketcheck.com/docs/api/cars/inventory/past-inventory-search
- https://edmunds.com/about/press/edmunds-report-reveals-a-car-with-100000-miles-is-more-valuable-than-shoppers-think.html (HTTP 403, not read)
