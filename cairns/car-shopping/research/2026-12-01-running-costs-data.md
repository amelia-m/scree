# Running costs and data feeds (topic 5)

> **Follow-up, 2026-12-02:** a verification pass settled some of this note's "Unverified" items and lists corrections to it in [2026-12-02-verify-depreciation-running.md](2026-12-02-verify-depreciation-running.md), under "Corrections to existing notes", and new answers to its "not found" items in [2026-12-02-gap-research.md](2026-12-02-gap-research.md).
> Those corrections were folded into the text below on 2026-12-04, each marked "corrected 2026-12-02" or "Follow-up 2026-12-02"; the source files keep the full evidence.

Research for `cairns/car-shopping/README.md`, done 2026-12-01 by a Claude Code research agent (Claude Opus 5.5).
CORS was checked by sending a request with an `Origin: https://example.github.io` header from the session's shell and reading the `access-control-allow-origin` response header; a browser was not used.

## Summary

The EPA fuel economy web service (fueleconomy.gov) needs no key, returns JSON, and answered with `access-control-allow-origin: *`, so a static page can call it directly from the browser.
Its vehicle record carries city, highway and combined MPG (`city08`, `highway08`, `comb08`) and, for EVs, kWh per 100 miles (`cityE`, `highwayE`, `combE`), plus PHEV utility factors, which covers every fuel input in the cost model.
NHTSA vPIC also needs no key and answered with `access-control-allow-origin: *`.
The EIA API v2 is free but needs a registered key that must go in the URL; it answered with `access-control-allow-origin: *`, and its terms (as read) do not forbid exposing the key or caching, but the key would be visible in a static page.
EIA publishes weekly regular gasoline for the Midwest (PADD 2) but no weekly Nebraska series: $3.187 per gallon for the week of 2026-11-30.
EIA's Nebraska residential electricity price was 13.87 cents per kWh in September 2026 (preliminary), well below the U.S. 18.17.
FRED needs a free key from a FRED account, allows 120 requests per minute, forbids caching or storing its content through the API, and requires a set notice; neither the FRED graph CSV nor the Federal Reserve's own G.19 download sent a CORS header, so FRED or G.19 rates need a server-side step or a hand-refreshed table.
The latest G.19 (released 2026-11-06) gives commercial bank new-car rates of 7.54% (60-month) and 7.17% (72-month) for August 2026; it has no used-car rate series, and the Fed's Data Download Program is to be removed on 2027-07-01.
AAA's 2026 Your Driving Costs puts new-car maintenance, repair and tires at 11.7 cents per mile and full-coverage insurance at $2,098 a year (5 years, 75,000 miles); the only age-banded maintenance figures found are old (BLS, 2012 data).
NAIC's latest state table puts Nebraska's 2024 average auto insurance expenditure at $1,108.40 and combined average premium at $1,345.35.

## Findings

### 1. EPA fuel economy data (fueleconomy.gov)

- **Web service.**
  The [web services page](https://www.fueleconomy.gov/feg/ws/index.shtml) (page shows "Updated: Friday November 20 2026") says data "are available in either JSON or XML format" and lists REST paths including `/ws/rest/vehicle/menu/year`, `/menu/make?year=`, `/menu/model?year=&make=`, `/menu/options?year=&make=&model=` (options carry the vehicle IDs), `/ws/rest/vehicle/{id}` and `/ws/rest/fuelprices`.
  The page mentions no key, registration, rate limit or terms of use (read 2026-12-01).
- **Browser access (CORS).**
  Calls to [`/ws/rest/vehicle/menu/year`](https://www.fueleconomy.gov/ws/rest/vehicle/menu/year) and [`/ws/rest/fuelprices`](https://www.fueleconomy.gov/ws/rest/fuelprices) with an `Accept: application/json` header returned `content-type: application/json` and `access-control-allow-origin: *` (checked 2026-12-01).
  Follow-up 2026-12-02 ([platform memo](2026-12-02-platform-memo.md)): without that header the service returns XML, which matters for webR, which cannot set request headers.
  The bulk file [`vehicles.csv.zip`](https://www.fueleconomy.gov/feg/epadata/vehicles.csv.zip) returned no CORS header (2.2 MB, last-modified 2026-11-20), so it is for a build step, not a browser fetch.
- **Fields.**
  The field list on the [web services page](https://www.fueleconomy.gov/feg/ws/index.shtml) defines `city08`, `highway08` and `comb08` as city, highway and combined MPG for fuel type 1 (MPGe for electric and CNG vehicles, footnote 11), `cityE`, `highwayE` and `combE` as electricity consumption "in kWh/100 miles", `cityUF` and `combinedUF` as the EPA utility factor ("share of electricity") for PHEVs, `combA08` as combined MPG on fuel type 2, and `fuelCost08` as annual fuel cost.
  Footnote 7 says annual fuel cost "is based on 15,000 miles, 55% city driving, and the price of fuel used by the vehicle"; footnote 9 says gasoline and diesel prices "are from the Energy Information Administration and are usually updated weekly".
  A live record, [vehicle 48764](https://www.fueleconomy.gov/ws/rest/vehicle/48764) (2025 Tesla Model 3 Long Range AWD), returned `comb08` 128, `combE` 26.3757, `range` 346 (fetched 2026-12-01).
- **API gotcha.**
  When a model has a single option, [`/menu/options`](https://www.fueleconomy.gov/ws/rest/vehicle/menu/options?year=2025&make=Tesla&model=Model%203%20Long%20Range%20AWD) returns `menuItem` as one object rather than an array, and an unknown model name returns the literal `null` (observed 2026-12-01 with `model=Camry`, which is not an EPA model name for 2025; EPA lists names such as "Camry HEV FF LE").
- **Fuel prices endpoint.**
  [`/ws/rest/fuelprices`](https://www.fueleconomy.gov/ws/rest/fuelprices) returned national prices including `"regular":"3.64"` and `"electric":"0.15"` on 2026-12-01; the regular figure matches EIA's U.S. average for the week of 2026-11-23 (3.642, see section 2), so it lags EIA by about a week.
- **Download formats.**
  The [download page](https://www.fueleconomy.gov/feg/download.shtml) offers datasets for all model years 1984 to 2026 (updated Friday November 20 2026) as zipped CSV, unzipped CSV and zipped XML, documented on the web services page, plus per-year zip files back to 1978 (CSV or Excel inside).
  The page notes that "MPGe and kWh/100 mile estimates for plug-in vehicles include losses that occur during charging" (raw text checked 2026-12-02).

### 2. EIA gasoline prices (Midwest or Nebraska)

- The [Gasoline and Diesel Fuel Update](https://www.eia.gov/petroleum/gasdiesel/) (release 2026-12-01, next 2026-12-08) shows regular gasoline for the Midwest (PADD2) at $3.604 (2026-11-16), $3.380 (2026-11-23) and $3.187 (2026-11-30) per gallon, up $0.447 from a year ago (the page's "change from year ago" column; the week-ago column reads -0.193, matching the fall from $3.380); U.S. at $3.505 for 2026-11-30.
- The state rows on that page are California, Colorado, Florida, Massachusetts, Minnesota, New York, Ohio, Texas and Washington; Nebraska has no weekly series there (read 2026-12-01).
- A full-history Excel file for Midwest regular gasoline exists at [EMM_EPMR_PTE_R20_DPGw.xls](https://www.eia.gov/dnav/pet/hist_xls/EMM_EPMR_PTE_R20_DPGw.xls) (last-modified 2026-12-01); it sent no CORS header.
  The file name was inferred from EIA's series naming and confirmed to exist; its contents were checked 2026-12-02: "Weekly Midwest Regular All Formulations Retail Gasoline Prices (Dollars per Gallon)", weekly values from 1992-05-11 to 2026-11-30, matching the figures above ([verify file](2026-12-02-verify-depreciation-running.md), item 6).

### 3. EIA residential electricity price for Nebraska

- [Electric Power Monthly Table 5.6.A](https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a) (data for September 2026, released 2026-11-24, next release 2026-12-23) gives residential average prices of 13.87 cents per kWh for Nebraska (13.46 in September 2025), 15.86 for the West North Central division and 18.17 for the U.S.
  The page notes 2026 values are preliminary.
- For comparison, AAA's 2026 study used 18 cents per kWh for EV charging ([AAA 2026 fact sheet](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf), September 2026), and the EPA fuel prices endpoint returned 0.15 (2026-12-01).

### 4. EIA API: key, access terms, limits, CORS

- **Key.**
  The [API documentation](https://www.eia.gov/opendata/documentation.php) says: "To call our API, you must use the unique API key assigned to you", keys are free and sent to the registration email, and "our API Key must always appear in the URL; it will not be detected in the HTTP headers" (WebFetch summary, read 2026-12-01).
  The [Open Data page](https://www.eia.gov/opendata/) says "EIA data is provided free of charge" and links to registration.
- **Limits.**
  The documentation says the API returns at most 5,000 rows in JSON (300 in XML), paginated with `offset` and `length`.
  The [API FAQ](https://www.eia.gov/opendata/faqs.php) says that keeping "your sustained rate less than ~9,000 per hour and your burst rate beneath 5 per second" avoids throttling, and that a key ban lasts "between a few seconds and a number of minutes" (raw text, read 2026-12-01).
- **Terms.**
  The [API Terms of Service Agreement](https://www.eia.gov/opendata/terms-of-service.php) (undated) allows using the API "to develop a service to search, display, analyze, retrieve, view and otherwise 'get' information from EIA data", asks that "EIA" or "U.S. Energy Information Administration" be used to identify the source, forbids implying endorsement and modifying content while claiming EIA as source, and reserves the right to limit or block use.
  The text read contains no clause on keeping the key secret and none on caching.
  The [copyright and reuse page](https://www.eia.gov/about/copyrights_reuse.php) says "U.S. government publications are in the public domain and are not subject to copyright protection" and asks for an acknowledgment with the publication date.
- **Route paths.**
  The documentation shows `https://api.eia.gov/v2/electricity/retail-sales/data?api_key=KEY&data[]=price&facets[sectorid][]=RES&frequency=monthly` as an example; `https://api.eia.gov/v2/petroleum/pri/gnd/data/` returned weekly gasoline data in the check below.
- **CORS.**
  A request to `https://api.eia.gov/v2/petroleum/pri/gnd/data/` returned `access-control-allow-origin: *` and `access-control-allow-methods: GET,POST` (2026-12-01).
  That check used the public placeholder key `DEMO_KEY`, not a registered key; it answered once with data, and a second call answered HTTP 429 `OVER_RATE_LIMIT` with `x-ratelimit-limit: 10`, so I stopped.
  The electricity route's CORS header was therefore not checked.

### 5. FRED and the Federal Reserve G.19 auto loan series

- **G.19 figures.**
  The [current G.19 release](https://www.federalreserve.gov/releases/g19/current/default.htm) (released 2026-11-06; raw text read 2026-12-01), Terms of Credit, not seasonally adjusted, commercial bank new car loans:

  | Period | 60-month | 72-month |
  |---|---|---|
  | 2024 | 8.16 | 8.29 |
  | 2025 | 7.65 | 7.80 |
  | 2025 Q4 | 7.24 | 7.50 |
  | 2026 Q1 | 7.53 | 7.53 |
  | 2026 Q2 | 7.14 | 6.97 |
  | 2026 Q3 (preliminary; August value) | 7.54 | 7.17 |

  Finance company new-car loans: 6.3% rate, 67-month maturity, $41,705 amount financed in 2026 Q2; the footnote says "The series of finance company new car loan terms included in previous releases are discontinued. They remain available from the Data Download Program" (raw text checked 2026-12-02), and Q3 shows n.a.
  The table has no used-car rate series.
  Bank rates are "simple unweighted averages of each bank's most common rate charged during the first calendar week of the middle month of each quarter" (raw text checked 2026-12-02), so only February, May, August and November carry values, and the release is "generally issued on the fifth business day of each month".
- **FRED series.**
  [RIFLPBCIANM72NM](https://fred.stlouisfed.org/series/RIFLPBCIANM72NM) ("Finance Rate on Consumer Installment Loans at Commercial Banks, New Autos 72 Month Loan", monthly, percent, not seasonally adjusted; updated 2026-10-07, next release 2026-12-07) shows 7.17 for August 2026.
  The FRED graph CSV for [RIFLPBCIANM60NM](https://fred.stlouisfed.org/graph/fredgraph.csv?id=RIFLPBCIANM60NM) ends at 7.54 (2026-08-01) and for RIFLPBCIANM72NM at 7.17, matching G.19.
  [TERMCBAUTO48NS](https://fred.stlouisfed.org/graph/fredgraph.csv?id=TERMCBAUTO48NS) (48-month) still has values through 2026-08-01 (7.47), although the current G.19 table shows only 60 and 72 months.
- **FRED API key.**
  The [API key page](https://fred.stlouisfed.org/docs/api/api_key.html) says "All web service requests require an API key", that keys are 32-character strings, that you cannot request them "without first logging into your" FRED account, and that developers should request a distinct key per application.
  A call without a key returned HTTP 400 "Variable api_key is not set" (2026-12-01).
- **FRED rate limit.**
  The [errors page](https://fred.stlouisfed.org/docs/api/fred/errors.html) says "Up to 120 requests per minute are allowed before being served a 429 error code" (raw text, read 2026-12-01).
- **FRED terms.**
  The [FRED legal page](https://fred.stlouisfed.org/legal/) (no date shown) forbids using the API "in connection with storing, caching, or archiving any portion of the FRED® Services or FRED® Content" and wholesale downloading, requires the notice "This product uses the FRED® API but is not endorsed or certified by the Federal Reserve Bank of St. Louis.", asks users to notify the Bank of unauthorized use of an API key, and permits personal, non-commercial uses including "Make a sweet app using our FRED through our free API" with FRED credited (raw text).
  Per the WebFetch summary, the general terms prohibit commercial use without written consent and some series are third-party copyrighted ("Copyrighted series contain the word 'Copyright' in their notes"); the RIFLPBCIANM72NM page shows a generic "Data in this graph are copyrighted" banner while its notes name only the Federal Reserve Board as source.
  Follow-up 2026-12-02: neither RIFLPBCIANM60NM nor RIFLPBCIANM72NM carries a "Copyright" note; both show only the generic banner.
- **CORS.**
  The FRED API error responses (missing key, unregistered key) carried no `access-control-allow-origin` header, and the no-key [fredgraph.csv](https://fred.stlouisfed.org/graph/fredgraph.csv?id=TERMCBAUTO48NS) download returned HTTP 200 with no CORS header (2026-12-01).
  A successful API call with a real key was not tested.
- **Federal Reserve Data Download Program.**
  The [G.19 DDP page](https://www.federalreserve.gov/datadownload/Choose.aspx?rel=G19) offers a "Terms of Credit" CSV package and a full SDMX/ZIP file, with no key mentioned; the zip (`Output.aspx?rel=G19&filetype=zip`) returned no CORS header.
  The page announces that "the Board plans to remove the preformatted data package option on March 31, 2027, in preparation for the July 1, 2027, DDP page removal", pointing users to FRED or XML downloads on the release pages (raw text, read 2026-12-01).

### 6. NHTSA vPIC

- The [vPIC API page](https://vpic.nhtsa.dot.gov/api/) (shows "Version: 4.10 Last Code Change 10/17/2026") mentions no key; formats are XML (default), CSV or JSON via `format=`; users "will be controlled by an automated traffic rate control mechanism", with no number given.
  It lists `DecodeVin`, `DecodeVinValues` (flat), the Extended variants, `DecodeVINValuesBatch` (up to 50 VINs), `GetAllMakes`, and `GetModelsForMakeYear` among others, and says "It is recommended to always send in the model year" (raw text checked 2026-12-02).
- A [DecodeVinValues call](https://vpic.nhtsa.dot.gov/api/vehicles/DecodeVinValues/5UXWX7C5*BA?format=json&modelyear=2011) returned JSON with `access-control-allow-origin: *` (2026-12-01), and its message says missing values mean NHTSA has no data on the variable, not that the feature is absent.
- No terms of use were found on the API page.

### 7. Maintenance and repair cost by age or mileage

- **AAA 2026 (new cars).**
  The [AAA 2026 Your Driving Costs fact sheet](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf) (September 2026; listed on the [AAA newsroom fact sheet page](https://newsroom.aaa.com/asset-type/fact-sheet/page/1) as dated 9/15/2026) puts maintenance, repair and tires at 11.7 cents per mile, averaged over five years and 75,000 miles, and "Includes retail parts & labor for routine maintenance specified by the vehicle manufacturer, a comprehensive extended warranty, repairs to wear-and-tear items that require service during 5 years of operation & one set of replacement tires."
  Same sheet: total $12,863 a year, depreciation $4,422 a year, finance $1,184 a year, fuel 17.3 cents per mile at $4.152 a gallon and 18 cents per kWh, license, registration and taxes $802 a year, sales-weighted MSRP $39,376; seven vehicle categories.
  The [AAA Mountain West press release](https://mwg.aaa.com/news/press-release/september-15-2026) of 2026-09-15 gives the same total and depreciation.
- **AAA 2025 by category.**
  The [2025 brochure](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf) (September 2025) gives maintenance cents per mile: small sedan 10.23, medium sedan 11.91, subcompact SUV 10.79, compact SUV (FWD) 11.64, medium SUV (4WD) 11.79, midsize pickup 11.44, half-ton crew-cab pickup 11.36, hybrid 9.75, electric 10.07, weighted average 11.04.
  Its comparison table at 15,000 miles a year gives medium-sedan maintenance of $1,358 (electric), $1,786 (gas) and $1,551 (hybrid) a year.
  The [2025 fact sheet](https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf) gives the 11.04 average with the same definition.
  The [2026 brochure](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf) gives maintenance by category: 11.10 to 12.16 cents per mile, weighted average 11.73; it has no hybrid or electric category (corrected 2026-12-02, [verify file](2026-12-02-verify-depreciation-running.md), item 8, which has the full table; was "No 2026 per-category maintenance table was found").
- **By age.**
  The only age-banded government figures found are [BLS, The Economics Daily, "Americans' aging autos"](https://www.bls.gov/opub/ted/2014/ted_20140509.htm) (published 2014-05-09, Consumer Expenditure Survey 2012 data, not inflation-adjusted): per vehicle per year, tires $101.75 (new to 5 years), $122.37 (6 to 10), $92.05 (11 to 15); motor repair and replacement $13.68, $39.89, $56.54; households with vehicles averaging 6 to 15 years old paid $151 more per vehicle per year for maintenance and repair than those with newer vehicles.
  These are old and partial (selected categories only).
- **By mileage.**
  Not found: no primary source gave maintenance cost as a function of odometer mileage.
  Follow-up 2026-12-02 ([gap research](2026-12-02-gap-research.md)): Argonne's 2021 TCO report (ANL/ESD-21/4, Figure 3.25) gives consumer maintenance-and-repair cost per mile by 25,000-mile interval from YourMechanic data: about $0.056 a mile at 0 to 25,000 miles rising to $0.157 at 75,000 to 100,000 and $0.200 at 175,000 to 200,000 (2019 dollars, read from the chart) ([ANL/ESD-21/4](https://afdc.energy.gov/files/u/publication/total_cost_of_ownership_quantification.pdf)).
  Searched "average car maintenance and repair cost by vehicle age year 1 to 10 study 2025"; Consumer Reports' owner-survey page looked relevant but refused the fetch (see Blocked).

### 8. Average insurance cost sources

- **NAIC (state level).**
  The [NAIC 2024 Auto Insurance Database Average Premium Supplement](https://content.naic.org/sites/default/files/2024-adb-average-premium-supplement.pdf) (September 2026, data year 2024) gives, Table 4 "Average Expenditure": Nebraska $1,108.40 (2024), $980.70 (2023), $872.22 (2022); countrywide $1,431.63 (2024).
  Table 5 "Combined Average Premium": Nebraska $1,345.35 (2024), $1,183.39 (2023); countrywide $1,612.81 (2024).
  The report defines average expenditure as liability plus collision plus comprehensive written premium divided by liability written exposures, and combined average premium as the sum of the three coverages' average premiums, so the first spreads physical-damage premium over all insured cars and the second approximates a car carrying all three coverages.
- **AAA (national, full coverage, new car).**
  The [AAA 2026 fact sheet](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf) gives $2,098 a year for a full coverage policy, driver under 65 with more than 6 years' experience, no accidents, suburban or city; the [2025 brochure](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf) gave $1,694 (weighted average) and ranged from $1,511 (small sedan) to $1,995 (electric), with medium-sedan EVs at $2,027.
- These sources disagree by design (different definitions and years); they are reported side by side, not averaged.

## Implications for the app

- **Use the EPA web service directly from the browser for MPG and kWh per 100 miles** (findings 1): year, make, model, options menus, then `/vehicle/{id}`; map `comb08`, `city08`, `highway08` to gas MPG, `combE`, `cityE`, `highwayE` to EV efficiency, and use `combinedUF` as the default electric share for plug-in hybrids.
  No key and `access-control-allow-origin: *` mean no proxy is needed for this feed.
  Code must accept `menuItem` as either an object or an array, and handle `null`.
- **Gas price default: EIA Midwest (PADD 2) weekly regular** (finding 2), labelled as Midwest, not Nebraska, with its week date.
  For a static site without a key, the EPA `/fuelprices` endpoint is a keyless, CORS-open fallback for the national regular price, about a week behind EIA (finding 1); a hand-refreshed settings value with its date is the other option.
- **Electricity price default: EIA Nebraska residential, from Table 5.6.A or the `electricity/retail-sales` API** (findings 3 and 4), shown with its month and the "preliminary" flag; keep a separate user-entered public charging price, since this figure is the residential tariff only.
- **EIA API in a static page** would expose the key in the URL (finding 4); the terms read do not forbid that, but anyone could reuse the key against its throttles.
  A static page could avoid the key entirely by shipping a small dated settings table refreshed by hand or by a scheduled build step.
- **Federal Reserve rate (rate source 2)**: the bank 60-month and 72-month new-car series (RIFLPBCIANM60NM, RIFLPBCIANM72NM) are the inputs (finding 5).
  FRED's API needs a key, has no observed CORS header, and forbids caching through the API, so a browser-only page cannot call it; options are a server-side call per use with the required notice, or a dated hand-entered value read from the G.19 release page.
  The value is quarterly in practice (sampled February, May, August, November), so a "last updated" date matters more than frequent fetching.
  The DDP removal on 2027-07-01 rules out building on the DDP CSV links.
  G.19 has no used-car series, so the used-car spread must come from topic 1's credit-tier source.
- **VIN decode via vPIC from the browser** (finding 6): no key, CORS open, `DecodeVinValues` with `modelyear` for a flat record; treat blank fields as unknown.
- **Maintenance default: AAA cents per mile for new cars** (finding 7): 11.7 cents per mile overall (2026), with 2025 category values (9.75 hybrid, 10.07 EV, 10.23 to 11.91 for gas segments) as a segment table.
  These are 5-year, 75,000-mile averages for new cars and include an extended warranty, so they understate later years; the README's "rising with age and mileage" needs a multiplier that no current primary source supplies.
  Follow-up 2026-12-02 ([gap research](2026-12-02-gap-research.md)): Argonne's 2021 TCO report gives a repair cost model by age (Eq. 3.13: `v * p * a_i * exp(0.00002 * MSRP)` per mile, `a_i` 0 in years 1 and 2 rising to 0.0167 in year 5 and 0.00333 a year after), in 2019 dollars from Edmunds 2020 data; no 2025 or 2026 source was found.
  Suggest a user-editable age multiplier with the BLS 2012 pattern cited only as evidence that costs rise after year 5, and the default curve labelled as an assumption.
- **Insurance stays user-entered** (README), with a hint showing NAIC Nebraska 2024 ($1,108 average expenditure, $1,345 combined average premium) and AAA 2026 national full coverage ($2,098), each labelled with its definition and year (finding 8).
- **Attribution text to plan for**: the FRED notice if the FRED API is used; "Source: U.S. Energy Information Administration" with the date for EIA values; EPA and NHTSA terms not found (findings 1, 4, 5, 6).

## Unverified

- That the EIA `electricity/retail-sales` route sends the same `access-control-allow-origin: *` header as the petroleum route: only the petroleum route was checked. Check: one request to that route with a registered key and an `Origin` header.
  Follow-up 2026-12-02 (item 1): partly settled; a DEMO_KEY call got HTTP 429 with `access-control-allow-origin: *`; a successful response was not seen.
- That a successful FRED API call (with a valid key) sends no CORS header: only error responses and fredgraph.csv were checked. Check: one keyed request with an `Origin` header, or a browser `fetch` from a test page.
  Follow-up 2026-12-02 (item 2): still open; needs a FRED key.
- That `DEMO_KEY` is a supported, documented way to call the EIA API: it worked once and was then rate-limited at 10 per window; no EIA page read mentions it (a search snippet attributes the behavior to the api.data.gov gateway). Check: EIA's Open Data pages or the api.data.gov developer manual.
  Follow-up 2026-12-02 (item 3): partly settled; api.data.gov documents DEMO_KEY (30 requests per IP an hour, 50 a day), but EIA's own pages do not mention it and EIA's gateway reported a limit of 10; either way it cannot serve an app.
- The fueleconomy.gov download page wording on plug-in charging losses, the vPIC endpoint descriptions and the G.19 footnotes on sampling week and finance company discontinuation are from WebFetch summaries, not raw text. Check: read the raw HTML of those pages.
  Follow-up 2026-12-02 (item 4): settled; all confirmed in raw text, and the findings above now quote it.
- Whether fueleconomy.gov or vPIC publish terms of use or rate limits for their APIs: none were on the API pages read. Check: fueleconomy.gov's Privacy/Security page and NHTSA's site policies.
  Follow-up 2026-12-02 (item 5): partly settled; fueleconomy.gov documents "may be freely distributed and used for non-commercial, scientific and educational purposes", with no API rate limit found; NHTSA's vPIC FAQ says there is no daily limit, but its About page says "There are quotas and rate limits" (conflict, no number given).
- Whether the Midwest gasoline XLS (EMM_EPMR_PTE_R20_DPGw.xls) holds the PADD 2 regular series: its existence and date were checked, its contents were not. Check: open the file.
  Follow-up 2026-12-02 (item 6): settled; see finding 2.
- Whether FRED's RIFLPBCIANM60NM and RIFLPBCIANM72NM series carry a "Copyright" note restricting reuse: only the 72-month series page notes were read, and they name only the Federal Reserve Board. Check: read both series' notes in full.
  Follow-up 2026-12-02 (item 7): settled; neither has a "Copyright" note.
- Whether a 2026 AAA brochure with per-category maintenance and insurance exists: not found in a search and the fact-sheet listing. Check: AAA newsroom report listings for September 2026.
  Follow-up 2026-12-02 (item 8): settled; it exists, see the maintenance finding.

## Blocked or unread

- [Consumer Reports, "The hidden cost of car ownership"](https://www.consumerreports.org/cars/car-maintenance/the-hidden-cost-of-car-ownership-a1854979198/): HTTP 403. It mattered because a search snippet says it reports owner maintenance and repair spending by vehicle age from CR's 2025 surveys, the age curve the README needs. Not retried.
- EIA API with `DEMO_KEY`: HTTP 429 on the second call (Midwest gasoline and Nebraska electricity queries). Not retried; the same figures were read from EIA's web tables instead.
- [EIA Open Data registration](https://www.eia.gov/opendata/) and the FRED account key page: not used, since sign-ups are out of scope.
- [api.data.gov developer manual](https://api.data.gov/docs/developer-manual): not opened; may document DEMO_KEY limits.
- [AAA Your Driving Costs calculator](https://aaa.com/autorepair/drivingcosts): not opened; it reportedly gives state-specific estimates, possibly Nebraska insurance and fees.
- Kelley Blue Book and ConsumerAffairs pages on average repair costs (search results only): secondary sources, not opened.

## Deferred and open questions

- **How to get the Fed rate into a static page**: FRED API through a server-side step with the required notice, versus a hand-refreshed dated value from the G.19 page. Bears on the platform choice; Amelia decides.
- **Whether to register for an EIA key and expose it in a static page** or keep gas and electricity prices as a dated settings table: Amelia decides (registration is an account with a third party).
- **The maintenance age and mileage curve**: no current primary source gives one; whether to ship an assumed multiplier (labelled as such), ask the user, or look further (for example at Consumer Reports' survey tables, which refused this agent): Amelia decides.
- **Which insurance figure to show as a hint** (NAIC average expenditure, NAIC combined average premium, AAA full coverage), or none: Amelia decides.
- **Gas price region**: Midwest PADD 2 weekly versus the EPA national figure versus a Nebraska-specific source (AAA state averages were not looked at): Amelia decides; a Nebraska state average source could be researched further.
  Follow-up 2026-12-02: decided, EIA weekly Midwest ("better than nothing").
  The [gap research](2026-12-02-gap-research.md) found AAA's Nebraska daily state average ($3.3636 regular, 2026-12-02) and Nebraska DWEE's weekly state series ($3.50, week of 2026-11-27); neither has an API or a CORS header.
- **Home versus public charging price**: only residential tariffs were researched; a public charging price source was not looked for. Amelia decides whether it is needed.
  Follow-up 2026-12-02: the [gap research](2026-12-02-gap-research.md) has Nebraska public charging prices (AAA, $0.367 per kWh); the decision is still open.
- **Tires** as a separate line: AAA includes one set in maintenance; whether the app keeps them inside maintenance or separate is Amelia's call.

## For other topics

- Topic 1 (financing): G.19 bank new-car rates, 60-month 7.54% and 72-month 7.17% for August 2026 ([G.19, 2026-11-06](https://www.federalreserve.gov/releases/g19/current/default.htm)); no used-car series in G.19; finance company new-car series discontinued (last 6.3%, 2026 Q2).
- Topic 1 (financing): AAA 2026 finance cost assumes a 5-year loan with 15% down at the national average rate ($1,184 a year) ([AAA 2026 fact sheet](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf)).
- Topic 3 (Nebraska taxes and fees): AAA 2026 national average license, registration and taxes $802 a year ([AAA 2026 fact sheet](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf)); national, not Nebraska.
- Topic 4 (depreciation): AAA 2026 depreciation $4,422 a year over 5 years and 75,000 miles on a $39,376 weighted MSRP; 2025 medium-sedan EV depreciation $7,088 a year versus $3,462 gas and $3,535 hybrid ([2025 brochure](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf)).

## Sources

All accessed 2026-12-01.

- https://www.fueleconomy.gov/feg/ws/index.shtml
- https://www.fueleconomy.gov/feg/download.shtml
- https://www.fueleconomy.gov/ws/rest/vehicle/menu/year
- https://www.fueleconomy.gov/ws/rest/fuelprices
- https://www.fueleconomy.gov/ws/rest/vehicle/48764
- https://www.fueleconomy.gov/ws/rest/vehicle/menu/options?year=2025&make=Tesla&model=Model%203%20Long%20Range%20AWD
- https://www.fueleconomy.gov/feg/epadata/vehicles.csv.zip (headers only)
- https://www.eia.gov/opendata/
- https://www.eia.gov/opendata/documentation.php
- https://www.eia.gov/opendata/faqs.php
- https://www.eia.gov/opendata/terms-of-service.php
- https://www.eia.gov/about/copyrights_reuse.php
- https://www.eia.gov/petroleum/gasdiesel/
- https://www.eia.gov/dnav/pet/hist_xls/EMM_EPMR_PTE_R20_DPGw.xls (headers only)
- https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a
- https://api.eia.gov/v2/petroleum/pri/gnd/data/ (with DEMO_KEY; headers and first rows)
- https://www.federalreserve.gov/releases/g19/current/default.htm
- https://www.federalreserve.gov/datadownload/Choose.aspx?rel=G19
- https://www.federalreserve.gov/datadownload/Output.aspx?rel=G19&filetype=zip (headers only)
- https://fred.stlouisfed.org/docs/api/fred/
- https://fred.stlouisfed.org/docs/api/api_key.html
- https://fred.stlouisfed.org/docs/api/fred/errors.html
- https://fred.stlouisfed.org/legal/
- https://fred.stlouisfed.org/series/RIFLPBCIANM72NM
- https://fred.stlouisfed.org/graph/fredgraph.csv?id=RIFLPBCIANM60NM
- https://fred.stlouisfed.org/graph/fredgraph.csv?id=RIFLPBCIANM72NM
- https://fred.stlouisfed.org/graph/fredgraph.csv?id=TERMCBAUTO48NS
- https://api.stlouisfed.org/fred/series/observations?series_id=TERMCBAUTO48NS&file_type=json (error responses only)
- https://vpic.nhtsa.dot.gov/api/
- https://vpic.nhtsa.dot.gov/api/vehicles/DecodeVinValues/5UXWX7C5*BA?format=json&modelyear=2011
- https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf
- https://newsroom.aaa.com/asset/2026_factsheet_your_driving_cost/
- https://newsroom.aaa.com/asset-type/fact-sheet/page/1
- https://mwg.aaa.com/news/press-release/september-15-2026
- https://newsroom.aaa.com/wp-content/uploads/2025/09/UPDATE-AAA-Fact-Sheet-Your-Driving-Cost-9.2025-1.pdf
- https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf
- https://www.bls.gov/opub/ted/2014/ted_20140509.htm
- https://content.naic.org/sites/default/files/2024-adb-average-premium-supplement.pdf
- https://www.consumerreports.org/cars/car-maintenance/the-hidden-cost-of-car-ownership-a1854979198/ (403, not read)
