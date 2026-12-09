# Verify: depreciation and running costs (part C)

Follow-up to `cairns/car-shopping/research/2026-12-01-depreciation.md` and `cairns/car-shopping/research/2026-12-01-running-costs-data.md`, under the task contract v1.0 of 2026-12-02 (part C).
Done 2026-12-02 by a Claude Code agent (Claude Opus 5.5).
All sources accessed 2026-12-02 unless stated.
Raw downloads are in `_scratch/followups/verify-depreciation-running-downloads/`; the scripts that read them and re-checked the notes' arithmetic are in `_scratch/followups/verify-depreciation-running-scripts/`.
The downloads and scripts named here stayed in the session's scratch folder and were not committed, so they are not in this repository.
Quotations below are from raw text (curl plus pdftotext, or HTML with tags stripped), not from WebFetch summaries; WebFetch was not used.

## Summary

The two notes list 17 unverified items (9 depreciation, 8 running costs).
Settled from a primary source: 7.
Corrected (the note's claim was wrong or misattributed): 2.
Partly settled (some evidence, a gap remains): 3.
Still open: 5, four of them because the only sources refused this agent (kbb.com, forcar.org and bls.gov answered 403) or need an account.

Main findings:

- AAA's 2026 study is over 5 years and 75,000 miles, and AAA itself says "Methodology updates make this year's results not directly comparable with last year's estimate" (AAA national release, 2026-09-15).
- The 2026 AAA brochure exists and gives per-category depreciation, maintenance and insurance for seven categories; small sedans depreciate $2,745 a year, as the snippet said.
  Hybrids and EVs are no longer separate categories in 2026: they are folded into the seven categories, with a separate EV, gas and hybrid comparison for four categories.
- AAA 2026's mileage adjustment to depreciation is $419 a year below and $484 above 15,000 miles a year (weighted average), about 8.4 and 9.7 cents per mile (my arithmetic), against 7.6 and 8.8 cents in 2025.
- Lacetera, Pope and Sydnor's paper confirms drops "on the order of $150 to $200" at each 10,000-mile threshold and about $20 at 1,000-mile thresholds; the data are wholesale auctions from January 2002 to September 2008, not 2011 as the note implies.
- The note's memory claim that BEA uses a geometric rate for consumer autos is wrong: BEA uses an empirical profile for autos, derived from new-car prices and NADA wholesale trade-in prices.
- KBB's own value definitions attach "as is" to the Private Party Value, not to the trade-in value, which assumes "an accurate appraisal of condition".
- The EIA Midwest gasoline XLS holds the weekly PADD 2 regular series from 1992-05-11 to 2026-11-30, with values matching the note.
- Wording the running-costs note took from WebFetch summaries (fueleconomy.gov charging losses, vPIC model year advice, G.19 sampling and discontinued finance-company series) is confirmed in raw text.
- Neither FRED auto-rate series has a "Copyright" note; both pages show only a generic banner.
- DEMO_KEY is documented by api.data.gov (30 requests per IP per hour, 50 per day), but EIA's own API pages do not mention it, and EIA's gateway reported a limit of 10.
- Every figure the depreciation note computed (BLS chained retention, AAA shares, implied `d` table, curve-fit table) reproduces to the stated precision.

## Results

### Depreciation note, item 1: AAA 2026 uses 5 years and 75,000 miles, and is not comparable with 2025

**Settled.**

- The AAA 2026 fact sheet (PDF created 2026-09-09) says "The costs for each of these categories as listed below are an average calculated over five years and 75,000 miles" and gives depreciation as "$4,422 loss in value/year", "Based on the difference between new-vehicle purchase price & estimated trade-in value at the end of five years & 75,000 miles" ([AAA fact sheet 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf)).
- AAA's national release of 2026-09-15 says "Note: Methodology updates make this year's results not directly comparable with last year's estimate. This year's Your Driving Costs analysis integrates select electric vehicles (EVs) and hybrids into standard vehicle categories that used to be exclusively traditional gas-powered models" ([AAA newsroom, 2026-09-15](https://newsroom.aaa.com/2026/09/aaa-new-vehicle-ownership-costs-hit-12863-annually/)).
  The same release says AAA "evaluated seven vehicle categories and 34 top-selling models".
- The AAA Mountain West release of the same date, which the note cited, does not contain the comparability sentence (searched its raw text for "compar", "method" and "integrat").
- On the same basis as the note's 2025 figure, 5 x $4,422 / $39,376 is 56.2% of MSRP over five years (my arithmetic; script `check_note_arithmetic.py`).

### Depreciation note, item 2: AAA 2026 small sedans depreciate $2,745 a year

**Settled.**

- The AAA 2026 brochure (PDF created 2026-09-09, linked from the fact sheet's "click here") gives "depreciation (15k mi/yr)" of $2,745 small sedan, $3,664 medium sedan, $3,075 subcompact SUV, $3,998 compact SUV, $4,913 medium SUV, $4,040 midsize pickup, $6,248 half-ton pickup and $4,422 weighted average ([AAA brochure 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf); [asset page](https://newsroom.aaa.com/asset/2026_brochure_your_driving_cost/)).
- Mileage adjustment rows ("Depreciation for mileage under or over 15,000 miles annually averaged over 5 years"): decreased depreciation at 10,000 miles a year $318 to $513 by category, $419 weighted average; increased at 20,000 miles $371 to $592, $484 weighted average (same brochure).
  Per mile, the weighted averages are 8.38 cents below and 9.68 cents above 15,000 (my arithmetic: $419 / 5,000 and $484 / 5,000).
- The EV, gas and hybrid comparison at 15,000 miles a year gives depreciation per year: medium sedan $6,786 electric, $3,330 gas, $3,739 hybrid; compact SUV $5,298, $3,568, $3,845; medium SUV $7,077, $5,052, $4,822; pickup $8,624, $6,446, $6,370 (same brochure, page 3).
  The page footnote says "Not all categories and models are available for analysis and cannot be directly compared to the average ownership total."

### Depreciation note, item 3: KBB says EVs drop 35% to 40% in the first year

**Still open.**

- Searched kbb.com for "Kelley Blue Book electric vehicle depreciation first year 35%"; the search summary attributes the 35% to 40% range to two KBB articles, [how to beat car depreciation](https://www.kbb.com/car-advice/how-to-beat-car-depreciation/) and [how much are electric cars](https://www.kbb.com/car-advice/how-much-electric-car-cost/) (snippet only, not opened).
- Both pages answered HTTP 403 to curl on 2026-12-02; not retried with another tool.
- Settles: Amelia opening or saving either page.

### Depreciation note, item 4: Lacetera, Pope and Sydnor, threshold drop sizes

**Settled, with a correction to the data period.**

- The full paper (NBER Working Paper 17030, May 2011) says, in its introduction: "cars with odometer values between 79,900 and 79,999 miles are sold on average for approximately $210 more than cars with odometer values between 80,000 and 80,100 miles", and "Regression analyses show significant price discontinuities at each 10,000-mile threshold from 10,000 to 100,000 miles. The size of the discontinuities is similar across each threshold, consistently on the order of $150 to $200" ([NBER w17030 PDF](https://www.nber.org/system/files/working_papers/w17030/w17030.pdf)).
- On 1,000-mile thresholds: "Regression analysis indicates that the value of a car drops, on average, by approximately $20 as it passes over a 1,000-mile threshold."
- By year, "Average discontinuities in each year range from $134 to $170 for fleet/lease cars and from $160 to $180 for dealer cars. As a percentage of the average price per year, the discontinuities are quite stable over time, ranging between 1.6% and 1.2%".
- Data: cars "brought to auction from January 2002 through September 2008", more than 22 million wholesale transactions.
- Bearing on the app: about $150 to $200 per 10,000 miles at the threshold, on top of the smooth mileage slope, in 2002 to 2008 dollars; small enough to ignore in a default, as the note concluded.

### Depreciation note, item 5: rule of thumb of 0.5% to 1% of value per 1,000 miles (forcar.org)

**Still open.**

- `https://forcar.org/` answered HTTP 403 to curl on 2026-12-02; not retried.
- No other source for the rule was searched; the AAA 2026 mileage adjustment (item 2) is a primary alternative in dollars, not percent.

### Depreciation note, item 6: KBB's four condition grades and an as-is trade-in

**Corrected in part; condition grades still open.**

- KBB's B2B "definitions of our values" page (undated, footer "© 2026 Kelley Blue Book, Inc.") says of the Private Party Value: "This is an 'as is' value that does not include any warranties. The final price depends on the car's actual condition and local market factors" ([KBB B2B definitions](https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values)).
- Of the trade-in value it says: "Kelley Blue Book's estimate of what a consumer can expect to receive from a dealer for a trade-in vehicle assuming an accurate appraisal of condition. This value will likely be less than the Kelley Blue Book® Private Party Value because the reselling dealer incurs the cost of safety inspections, reconditioning and other costs of doing business."
- So "as is" belongs to the Private Party Value, not to trade-in; see Corrections.
- The page does not name the condition grades (searched its text for "Excellent" and "Very Good": no hits).
  `https://www.kbb.com/faq/values/` answered HTTP 403 on 2026-12-02, so the four grades remain snippet only.

### Depreciation note, item 7: MarketCheck first-party endpoints on a free key

**Still open.**

- Re-read the [MarketCheck pricing page](https://developers.marketcheck.com/pricing) (undated) on 2026-12-02: the Free plan still lists "500 Calls Per Month", "5 Calls Per Second", "100 Mile Radius Restriction", "Not included: Access to 3rd Party API's", and no per-plan endpoint list.
  Its cost estimator shows Inventory Search and other APIs at $0.00 on Free, but that is a fee estimate, not a statement of access.
- The [MarketCheck terms](https://developers.marketcheck.com/terms) (undated) say in 1.3 "You must keep your API keys, dashboard login credentials, and any MCP authentication material secure and confidential" and in 1.4 forbid more than one account "to evade rate limits, free-tier limits".
- Settles: signing up (Amelia's decision) or MarketCheck support.

### Depreciation note, item 8: the BLS chart's "age 0" row means the first year of ownership

**Still open.**

- `https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm` answered HTTP 403 to curl on 2026-12-02, so no further bls.gov page was fetched.
- A search of bls.gov found the parent article, "A consumption measure for automobiles", Monthly Labor Review 2024, at `https://www.bls.gov/opub/mlr/2024/article/a-consumption-measure-for-automobiles.htm` (snippet only, not opened).
  The search summary says the article reports 23.9% "for age 0" as the steepest first-year drop, uses a nonparametric approach compared with a constant geometric rate, and estimates a constant geometric rate for cars 11 and over because of thin samples (snippet only, not opened).
- Settles: Amelia opening or saving that article.

### Depreciation note, item 9: BEA's geometric rate for consumer autos; Wykoff 1970 and Storchmann 2004

**Corrected (BEA); papers identified, findings not checked.**

- BEA's "BEA Depreciation Estimates" (PDF created 2013-09-30) lists "Durable goods owned by consumers, Motor vehicles and parts, Autos /12/" with no geometric rate, and footnote 12 says "Depreciation rates for autos are derived by BEA from data on new and used auto prices" ([BEA depreciation rates](https://apps.bea.gov/national/pdf/BEA_depreciation_rates.pdf)).
  Consumer trucks carry geometric rates (0.2316 before 1992, 0.1925 from 1992).
- BEA's methodology "Fixed Assets and Consumer Durable Goods in the United States, 1925-97" (September 2003) says "For computer and computer peripheral equipment and for autos, information on used asset prices is extensive, and the actual empirical profiles are used", "For autos, the profiles are derived from new car prices and used car prices (from the National Automobile Dealer Association's Official Wholesale Used Car Trade-In Guide) for a sample of models", and footnote 67 "an actual empirical profile is used for autos rather than the geometric rate estimated by Hulten and Wykoff" ([BEA Fixed Assets 1925-97](https://www.bea.gov/sites/default/files/methodologies/Fixed-Assets-1925-97.pdf)).
- Its Table B gives the auto profile ("In values relative to the price of a new asset", all years): 0.8208 at age 1, 0.5890 at 2, 0.4862 at 3, 0.4063 at 4, 0.3258 at 5, 0.2414 at 6, 0.1811 at 7, falling to 0 at age 13.
  This is a cohort profile and, per the 2013 document's note 2, more convex than a single car's because cars in a cohort retire at different ages, so it is not a resale curve for one car.
- Wykoff, "Capital Depreciation in the Postwar Period: Automobiles", Review of Economics and Statistics 52(2), May 1970, pages 168 to 172, exists ([RePEc](https://ideas.repec.org/a/tpr/restat/v52y1970i2p168-72.html)); RePEc shows no abstract and the paper was not read.
- Storchmann, "On the Depreciation of Automobiles: An International Comparison", Transportation 31(4), November 2004, pages 371 to 408, exists ([RePEc](https://ideas.repec.org/a/kap/transp/v31y2004i4p371-408.html)); RePEc shows no abstract and the full text is restricted to subscribers.
  A search summary says it finds geometric depreciation a reasonable approximation, about 31% a year in OECD countries (snippet only, not opened).

### Running-costs note, item 1: EIA `electricity/retail-sales` route sends `access-control-allow-origin: *`

**Partly settled.**

- One request on 2026-12-02 at 18:36 UTC to `https://api.eia.gov/v2/electricity/retail-sales/data/` with `api_key=DEMO_KEY` and an `Origin` header answered HTTP 429 `OVER_RATE_LIMIT` with `access-control-allow-origin: *`, `x-ratelimit-limit: 10` and `x-ratelimit-remaining: 0`.
  I stopped there.
- So the electricity route's gateway sends the header on an error response; a successful response was not seen.
  Settles: one request with a registered key.

### Running-costs note, item 2: a successful FRED API call sends no CORS header

**Still open.** Needs a FRED key, which needs a FRED account (out of scope). No call was made.

### Running-costs note, item 3: DEMO_KEY is a documented way to call the EIA API

**Partly settled.**

- The [api.data.gov developer manual](https://api.data.gov/docs/developer-manual/) (undated) says "In documentation examples, the special DEMO_KEY api key is used. This API key can be used for initially exploring APIs prior to signing up, but it has much lower rate limits", with "Hourly Limit: 30 requests per IP address per hour" and "Daily Limit: 50 requests per IP address per day".
- EIA's own [API documentation](https://www.eia.gov/opendata/documentation.php) and [API FAQ](https://www.eia.gov/opendata/faqs.php) contain neither "DEMO_KEY" nor "api.data.gov" (raw text searched 2026-12-02).
- EIA's gateway reported `x-ratelimit-limit: 10`, not 30, both on 2026-12-01 (running-costs note) and 2026-12-02, so whether EIA's API sits behind api.data.gov with its stated DEMO_KEY limits is not confirmed.
- Either way, DEMO_KEY is not something EIA documents, and 10 requests a window shared by IP cannot serve an app.

### Running-costs note, item 4: wording taken from WebFetch summaries

**Settled.**

- fueleconomy.gov download page (datasets "Updated: Friday November 20 2026"), raw text: "MPGe and kWh/100 mile estimates for plug-in vehicles include losses that occur during charging" ([download page](https://www.fueleconomy.gov/feg/download.shtml)).
- vPIC API page ("Version: 4.10 Last Code Change 10/17/2026"), raw text: "It is recommended to always send in the model year"; "Decode VIN (flat format) in a Batch (max 50 VINs per batch)"; "Users/Applications attempting to use vPIC APIs will be controlled by an automated traffic rate control mechanism" ([vPIC API](https://vpic.nhtsa.dot.gov/api/)).
- G.19 (released 2026-11-06), raw text: "Interest rates for new-car loans and personal loans at commercial banks are simple unweighted averages of each bank's most common rate charged during the first calendar week of the middle month of each quarter"; "The series of finance company new car loan terms included in previous releases are discontinued. They remain available from the Data Download Program"; "This release is generally issued on the fifth business day of each month" ([G.19 current](https://www.federalreserve.gov/releases/g19/current/default.htm)).

### Running-costs note, item 5: terms of use or rate limits for fueleconomy.gov and vPIC

**Partly settled; the two NHTSA pages conflict.**

- fueleconomy.gov's [security notice](https://www.fueleconomy.gov/feg/ORNL-disclaimer.htm) (undated), "Copyright Status": "Documents provided from the web server were sponsored by a contractor of the U.S. Government under contract DE-AC05-00OR22725 ... These documents may be freely distributed and used for non-commercial, scientific and educational purposes."
  Photographs are owned by manufacturers or Ward's and used with permission.
  No API rate limit was found there or on the [FAQ page](https://www.fueleconomy.gov/feg/info.shtml) (searched for "web service", "API" and "rate limit": no hits).
- vPIC [FAQ](https://vpic.nhtsa.dot.gov/api/Home/Index/FAQ) (undated): "NHTSA is a government agency and the services provided on the API are free for use by the public as an offering as a part of our Open Data initiatives; and There is no need to register your application to use the services"; "No there is no limit to the amount of actions that can be run on the API per day"; "we can easily handle between 1000 – 2000 transactions / minute on the servers" (the dash in that range is NHTSA's own character, quoted as it appears).
- vPIC [About](https://vpic.nhtsa.dot.gov/About) (undated): "There are quotas and rate limits associated with the usage of the vPIC API, and you can avoid reaching the limits by using the standalone databases."
- **Conflict, not reconciled:** the FAQ says no daily limit; the About page says there are quotas and rate limits.
  Neither gives a number for a per-client limit.
- NHTSA's general [terms of use](https://www.nhtsa.gov/about-nhtsa/terms-use) answered HTTP 403; not retried.

### Running-costs note, item 6: the Midwest gasoline XLS holds the PADD 2 regular series

**Settled.**

- The file's text strings read "Weekly Midwest Regular All Formulations Retail Gasoline Prices (Dollars per Gallon)", source key "EMM_EPMR_PTE_R20_DPG", "Latest Data for 11/30/2026", "Release Date: 12/1/2026", "Next Release Date: 12/8/2026", "Source: U.S. Energy Information Administration" ([EMM_EPMR_PTE_R20_DPGw.xls](https://www.eia.gov/dnav/pet/hist_xls/EMM_EPMR_PTE_R20_DPGw.xls)).
- A byte scan for numeric cells (script `read_xls_numbers.py`) found weekly values from 1992-05-11 ($1.103) to 2026-11-30 ($3.187), including 2026-11-16 at $3.604, matching the note's figures from the Gasoline and Diesel Fuel Update.
  The scan does not walk the OLE container and missed the 2026-11-23 row, so it is a check of content, not a reader for the app.
- The file names its HTML equivalent: `https://www.eia.gov/dnav/pet/hist/LeafHandler.ashx?n=PET&s=EMM_EPMR_PTE_R20_DPG&f=W` (not opened).

### Running-costs note, item 7: FRED series carry a "Copyright" note

**Settled.**

- Both [RIFLPBCIANM60NM](https://fred.stlouisfed.org/series/RIFLPBCIANM60NM) and [RIFLPBCIANM72NM](https://fred.stlouisfed.org/series/RIFLPBCIANM72NM) (both "Updated: Oct 7, 2026", next release 2026-12-07) show the banner "Data in this graph are copyrighted. Please review the copyright information in the series notes before sharing."
- Their notes read "Source: Board of Governors of the Federal Reserve System (US) Release: G.19 Consumer Credit ... Notes: For questions on the data, please contact the data source", with no other occurrence of "copyright" on either page (2 hits each, both the banner).
- So neither series carries the "Copyright" note that the FRED terms use to mark third-party series; the banner appears to be generic (inference from the page text).
- Values on the pages: August 2026 7.54 (60-month) and 7.17 (72-month); May 2026 7.14 and 6.97; matching the note.

### Running-costs note, item 8: a 2026 AAA brochure with per-category maintenance and insurance

**Settled.** It exists ([AAA brochure 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf)).

| 2026 category | Maintenance (cents/mile) | Full-coverage insurance ($/yr) | Depreciation ($/yr, 15k mi) | License, registration, taxes ($/yr) |
|---|---|---|---|---|
| Small sedan | 11.10 | 1,623 | 2,745 | 512 |
| Medium sedan | 11.42 | 1,788 | 3,664 | 675 |
| Subcompact SUV | 11.62 | 2,169 | 3,075 | 587 |
| Compact SUV | 12.06 | 2,294 | 3,998 | 741 |
| Medium SUV | 12.16 | 2,469 | 4,913 | 867 |
| Midsize pickup | 11.26 | 1,867 | 4,040 | 830 |
| Half-ton pickup | 11.82 | 2,134 | 6,248 | 1,078 |
| Weighted average | 11.73 | 2,098 | 4,422 | 802 |

- The EV, gas and hybrid comparison gives maintenance per year at 15,000 miles: medium sedan $1,602, $1,827, $1,619; compact SUV $1,402, $1,954, $1,506; medium SUV $1,784, $1,829, $1,902; pickup $1,618, $1,788, $1,539.
- Unlike 2025 (nine categories with hybrid and electric as their own categories), 2026 has no hybrid or electric category row, so the running-costs note's segment table (9.75 hybrid, 10.07 EV) has no 2026 equivalent.

### Arithmetic in the depreciation note

**Checked, all reproduce.**

`check_note_arithmetic.py` recomputes the BLS chained retention (76.1%, 44.7%, 25.1%), the AAA 2025 share (55.7%) and per-mile adjustments (7.6 and 8.8 cents), AutoFinder's 35.2%, all 15 cells of the implied-`d` table, and all 20 cells of the curve-fit table, each within the note's rounding; it exits 1 on any mismatch.
Output of the final run: "FAILED: none", exit 0.
Its first run failed on the Experian/KBB row because I had chained Experian's yearly percentages as rates on the remaining value; they are shares of the original price (16 + 12 + 11 + 9 + 7 = 55, leaving 45%, as the note says), and the script now says so in a comment.
The note's figures were right; the error was the script's.

## Corrections to existing notes

For the integrating session to apply; I edited nothing.

1. `research/2026-12-01-depreciation.md`, line 36.
   Old: "The release text did not state the period and mileage; news coverage says AAA warned 2026 is not directly comparable with 2025 (snippet only, not opened)."
   New: "AAA's 2026 study is over five years and 75,000 miles (2026 fact sheet), and AAA's national release says 'Methodology updates make this year's results not directly comparable with last year's estimate', because 2026 folds EVs and hybrids into the standard categories."
   Sources: [AAA fact sheet 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf), [AAA newsroom 2026-09-15](https://newsroom.aaa.com/2026/09/aaa-new-vehicle-ownership-costs-hit-12863-annually/).
2. `research/2026-12-01-depreciation.md`, line 67.
   Old: "Old data (2011); it bears on ..."
   New: "Old data (wholesale auctions January 2002 to September 2008; paper May 2011); drops are about $150 to $200 at 10,000-mile thresholds and about $20 at 1,000-mile thresholds; it bears on ..."
   Source: [NBER w17030 PDF](https://www.nber.org/system/files/working_papers/w17030/w17030.pdf).
3. `research/2026-12-01-depreciation.md`, line 68.
   Old: "Condition: Kelley Blue Book values used cars at four condition levels (Fair, Good, Very Good, Excellent) and its trade-in value assumes the car is taken in as is (snippet only, not opened; ...)."
   New: "Condition: Kelley Blue Book values used cars at four condition levels (Fair, Good, Very Good, Excellent) (snippet only, not opened; kbb.com refused this agent). KBB's value definitions call the Private Party Value 'an "as is" value that does not include any warranties', and say the trade-in value assumes 'an accurate appraisal of condition' and 'will likely be less than' the Private Party Value."
   Source: [KBB B2B definitions](https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values).
4. `research/2026-12-01-depreciation.md`, line 109.
   Old: "The 2026 category breakdown was not found on an AAA page."
   New: "The 2026 brochure gives seven categories (EVs and hybrids folded in, with a separate EV, gas and hybrid comparison for four categories) and a mileage adjustment of $419 below and $484 above 15,000 miles a year (weighted average)."
   Source: [AAA brochure 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf).
5. `research/2026-12-01-depreciation.md`, line 160 (Unverified, from memory).
   Old: "From memory, not checked: that BEA uses a geometric rate for consumer autos in its fixed asset accounts, and older academic work (Wykoff 1970, Storchmann 2004) on non-constant car depreciation; ..."
   New: "BEA does not use a geometric rate for autos: it uses an empirical profile from new-car prices and NADA wholesale trade-in prices (BEA Fixed Assets 1925-97 methodology, 2003; BEA depreciation rates table, 2013, footnote 12). Wykoff (1970, Review of Economics and Statistics 52(2)) and Storchmann (2004, Transportation 31(4)) exist; their findings were not read."
   Sources: [BEA Fixed Assets 1925-97](https://www.bea.gov/sites/default/files/methodologies/Fixed-Assets-1925-97.pdf), [BEA depreciation rates](https://apps.bea.gov/national/pdf/BEA_depreciation_rates.pdf).
6. `research/2026-12-01-running-costs-data.md`, line 39.
   Old: "(WebFetch summary; wording not checked in raw text)."
   New: "(raw text checked 2026-12-02)."
   Source: [fueleconomy.gov download page](https://www.fueleconomy.gov/feg/download.shtml).
7. `research/2026-12-01-running-costs-data.md`, lines 46 and 87 to 89 and 112: the XLS contents, the G.19 footnotes and the vPIC model-year advice are now checked in raw text; replace "its contents were not opened", "(WebFetch summary of footnote 6)", "Per the WebFetch summary" and "(WebFetch summary)" with the raw quotations under Results, running-costs items 4 and 6.
   Note the raw G.19 wording is "first calendar week of the middle month of each quarter", and the discontinued finance-company series "remain available from the Data Download Program".
8. `research/2026-12-01-running-costs-data.md`, line 126.
   Old: "No 2026 per-category maintenance table was found."
   New: "The 2026 brochure gives maintenance by category: 11.10 to 12.16 cents per mile, weighted average 11.73; it has no hybrid or electric category."
   Source: [AAA brochure 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf).
9. `research/2026-12-01-running-costs-data.md`, line 101: add "Neither RIFLPBCIANM60NM nor RIFLPBCIANM72NM carries a 'Copyright' note; both show only the generic banner (read 2026-12-02)."

Not a correction but an update for the integrating session to consider: the depreciation note's mileage default (Implications item 5, "about 7.6 to 8.8 cents per mile", AAA 2025) has a 2026 equivalent of about 8.4 to 9.7 cents per mile (AAA 2026 brochure, my arithmetic).

## Still unverified

Each with what was searched and the check that would settle it.

- KBB says EVs lose 35% to 40% in the first year: searched kbb.com; both candidate pages answered 403. Settle by Amelia opening or saving one of them.
- The forcar.org 0.5% to 1% per 1,000 miles rule: forcar.org answered 403. Settle by Amelia opening the page; or drop it in favour of AAA's dollar adjustment.
- KBB's four condition grades: kbb.com/faq/values answered 403, and the B2B page does not name them. Settle by Amelia opening the KBB values FAQ.
- MarketCheck first-party endpoints on a free key: pricing and terms re-read, no per-plan list. Settle by signing up (Amelia) or asking MarketCheck support.
- The BLS chart's "age 0" row as the first year of ownership: the parent MLR article is identified (search only); bls.gov refused curl. Settle by Amelia opening the article.
- The EIA electricity route on a successful response sends `access-control-allow-origin: *`: only a 429 response was seen. Settle with one keyed request.
- A successful keyed FRED call sends no CORS header: not tested. Settle with one keyed request or a browser fetch from a test page.
- Whether EIA's gateway is api.data.gov and its DEMO_KEY limits apply: EIA pages silent, observed limit 10 against api.data.gov's 30. Settle by asking EIA, or not needed if DEMO_KEY is not used.
- Storchmann (2004) finds geometric depreciation a reasonable approximation at about 31% a year for OECD countries: search summary only. Settle by reading the paper (subscription).
- From this report: that the FRED banner is generic is an inference from the absence of a "Copyright" note; settle by asking FRED, if it matters.

## Blocked or unread

- `https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm`: HTTP 403 to curl, 2026-12-02. After it, no other bls.gov page was fetched, including the MLR article `https://www.bls.gov/opub/mlr/2024/article/a-consumption-measure-for-automobiles.htm`, which holds the meaning of the age rows.
- `https://www.kbb.com/car-advice/how-to-beat-car-depreciation/` and `https://www.kbb.com/car-advice/how-much-electric-car-cost/`: HTTP 403; they may hold the EV first-year figure.
- `https://www.kbb.com/faq/values/`: HTTP 403; condition grades.
- `https://forcar.org/`: HTTP 403; the per-1,000-mile rule.
- `https://www.nhtsa.gov/about-nhtsa/terms-use`: HTTP 403; NHTSA's general terms.
- `https://api.eia.gov/v2/electricity/retail-sales/data/` with DEMO_KEY: HTTP 429 on the only call; stopped.
- Storchmann (2004) full text: restricted to subscribers; not attempted.
- Wykoff (1970) full text: not attempted (JSTOR).
- The EIA HTML history page for the Midwest series (`LeafHandler.ashx?n=PET&s=EMM_EPMR_PTE_R20_DPG&f=W`): not opened; not needed once the XLS was read.

API calls made (contract: no-account or demo-key APIs, stop at the first 429): one, the EIA DEMO_KEY request above, 2026-12-02 18:36 UTC, answered 429.
Everything else fetched was a web page or a published file, not an API.

## Deferred and open questions

Who decides: Amelia, in every case.

- **Mileage adjustment default: AAA 2025 (about 7.6 and 8.8 cents per mile) or AAA 2026 (about 8.4 and 9.7 cents per mile)?** The 2026 figures are newer but AAA says 2026 is not directly comparable with 2025.
- **Segment defaults from AAA: the 2025 nine categories (hybrid and EV separate) or the 2026 seven categories (EV and hybrid folded in, with a four-category powertrain comparison)?** This bears on the existing open thread on sedan and luxury defaults.
- **Whether to open or save the blocked pages yourself:** the BLS MLR article (settles the age 0 meaning and the method), KBB's EV and condition pages, and forcar.org. Agents stop at a 403.
- **Whether to research Storchmann (2004) and the BEA auto profile further for the curve-form question.** Both bear on the open "third parameter" thread; BEA's profile is a cohort profile including retirements, so it would need care before use.
- **The vPIC limit conflict (FAQ: no daily limit; About page: quotas and rate limits):** whether the app needs a client-side throttle or the standalone database. Bears on the platform choice.
- Carried unchanged from the notes, and still open after this pass: the price basis for depreciation defaults; the asking-to-trade-in haircut; the third curve parameter; the slower, typical and faster band; MarketCheck sign-up; the defaults refresh cadence; nominal or real depreciation; the Fed rate route; the EIA key; the maintenance age curve; the insurance hint; the gas price region; home versus public charging; tires as a line.
  This pass found nothing that settles any of them, except that DEMO_KEY is not a usable substitute for an EIA key (10 requests a window, undocumented by EIA).

## For other parts

- Part A (financing): G.19 raw text confirms bank new-car rates are "simple unweighted averages of each bank's most common rate charged during the first calendar week of the middle month of each quarter" ([G.19](https://www.federalreserve.gov/releases/g19/current/default.htm), released 2026-11-06).
- Part B (Nebraska): AAA 2026 national license, registration and taxes by category, $512 (small sedan) to $1,078 (half-ton pickup), $802 weighted ([AAA brochure 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf)); national, not Nebraska.
- Part D, question 1 (maintenance by age): AAA 2026 gives new-car maintenance by category over the first five years only (table under running-costs item 8); no age curve.
- Part D, question 2 (asking, private-party, trade-in gap): KBB's [value definitions](https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values) define auction, trade-in, private-party and dealer-listing values and say trade-in "will likely be less than" private party; no percentages.
- Part D, question 4 (Nebraska gas price source): the EIA Midwest XLS is machine-readable with a byte-level reader but carries no Nebraska series; its HTML twin is `LeafHandler.ashx?n=PET&s=EMM_EPMR_PTE_R20_DPG&f=W`.
- Part E (fixtures): depreciation over 5 years at AAA 2026 is $4,422 a year on $39,376 (56.2%); the Experian table's percentages are shares of original price, not rates on remaining value, a mistake a fixture could catch (it moves five-year retention from 45.0% to 55.5%).
- Part F (platform): MarketCheck terms 1.3 require API keys be kept "secure and confidential", which a key in a static page would not be; vPIC FAQ says no registration and 1,000 to 2,000 transactions a minute handled, while its About page mentions quotas; EIA DEMO_KEY was limited to 10 a window; fueleconomy.gov's notice allows free use "for non-commercial, scientific and educational purposes".

## Sources

All accessed 2026-12-02.

- https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf (PDF created 2026-09-09)
- https://newsroom.aaa.com/asset/2026_brochure_your_driving_cost/
- https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf (PDF created 2026-09-09)
- https://newsroom.aaa.com/2026/09/aaa-new-vehicle-ownership-costs-hit-12863-annually/ (2026-09-15)
- https://mwg.aaa.com/news/press-release/september-15-2026 (2026-09-15)
- https://www.nber.org/system/files/working_papers/w17030/w17030.pdf (May 2011)
- https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values (undated, © 2026)
- https://developers.marketcheck.com/pricing (undated)
- https://developers.marketcheck.com/terms (undated)
- https://apps.bea.gov/national/pdf/BEA_depreciation_rates.pdf (PDF created 2013-09-30)
- https://www.bea.gov/sites/default/files/methodologies/Fixed-Assets-1925-97.pdf (September 2003)
- https://ideas.repec.org/a/kap/transp/v31y2004i4p371-408.html (bibliographic record)
- https://ideas.repec.org/a/tpr/restat/v52y1970i2p168-72.html (bibliographic record)
- https://www.eia.gov/dnav/pet/hist_xls/EMM_EPMR_PTE_R20_DPGw.xls (release 2026-12-01)
- https://www.eia.gov/opendata/documentation.php (undated)
- https://www.eia.gov/opendata/faqs.php (undated)
- https://api.data.gov/docs/developer-manual/ (undated)
- https://api.eia.gov/v2/electricity/retail-sales/data/ (one DEMO_KEY call, HTTP 429)
- https://www.fueleconomy.gov/feg/download.shtml (datasets updated 2026-11-20)
- https://www.fueleconomy.gov/feg/ORNL-disclaimer.htm (undated)
- https://www.fueleconomy.gov/feg/info.shtml (undated)
- https://vpic.nhtsa.dot.gov/api/ (version 4.10, last code change 2026-10-17)
- https://vpic.nhtsa.dot.gov/api/Home/Index/FAQ (undated)
- https://vpic.nhtsa.dot.gov/About (undated)
- https://www.federalreserve.gov/releases/g19/current/default.htm (released 2026-11-06)
- https://fred.stlouisfed.org/series/RIFLPBCIANM60NM (updated 2026-10-07)
- https://fred.stlouisfed.org/series/RIFLPBCIANM72NM (updated 2026-10-07)
- https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm (HTTP 403, not read)
- https://www.kbb.com/car-advice/how-to-beat-car-depreciation/ (HTTP 403, not read)
- https://www.kbb.com/car-advice/how-much-electric-car-cost/ (HTTP 403, not read)
- https://www.kbb.com/faq/values/ (HTTP 403, not read)
- https://forcar.org/ (HTTP 403, not read)
- https://www.nhtsa.gov/about-nhtsa/terms-use (HTTP 403, not read)
- https://www.bls.gov/opub/mlr/2024/article/a-consumption-measure-for-automobiles.htm (search result only, not opened)
