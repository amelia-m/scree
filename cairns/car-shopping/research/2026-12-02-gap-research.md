# Gap research (part D): maintenance by age, price gaps, public charging, Nebraska gas price

Follow-up research for `cairns/car-shopping/README.md`, done 2026-12-02 by a Claude Code research agent (Claude Opus 5.5) under task contract v1.0, part D.
All pages were accessed 2026-12-02 unless a line says otherwise.
Raw downloads are in `_scratch/followups/gap-research-downloads/`; the scripts that summarised them and checked the arithmetic are in `_scratch/followups/gap-scripts/`.
The downloads and scripts named here stayed in the session's scratch folder and were not committed, so they are not in this repository.

## Summary

1. **Maintenance and repair by age and mileage: found.**
   Argonne National Laboratory's 2021 total cost of ownership report (ANL/ESD-21/4) gives a repair cost model by vehicle age, scaled by MSRP, vehicle type and powertrain, with its coefficients printed, plus fleet maintenance-and-repair cost per mile by age (years 1 to 15) and consumer repair-shop cost per mile by 25,000-mile interval (0 to 200,000 miles).
   All of it is in 2019 dollars and rests on 2008 to 2020 data; the report itself says "More research is needed to understand how consumer M&R costs change by age and mileage."
   FHWA's 1984 cost-of-owning study gives a full year-by-year schedule for 12 years, read from the page images, but it is 42 years old and a modelled schedule.
   No current (2025 or 2026) primary source with an age curve was readable; Consumer Reports' 2025 survey tables remain behind a refusal.
2. **Dealer asking price, private-party price and trade-in value for the same car: partly found.**
   Kelley Blue Book's own definitions page fixes the order (trade-in below private party below typical listing price) and says why, but gives no size.
   One peer-reviewable measurement was found: Biglaiser, Li, Murry and Zhou (working paper, February 2019), using 5.3 million Pennsylvania transactions from 2007 to 2014, find dealer transaction prices above private-party prices for the same make, model, year, trim and mileage, peaking at $3,500 to $4,000 at age 6 (on a dealer car of about $12,000) and reaching a dealer-to-private ratio of about 2 at age 10.
   No primary source found for the trade-in to private-party gap; the only figures seen were snippet-only (an Edmunds model page; Autotrader's "15% or 20%").
3. **Public EV charging prices in Nebraska: found, with limits.**
   AAA's EV charging page gives a daily state average for all public charging: Nebraska $0.367 per kWh across 200 chargers, against a U.S. average of $0.419 (read 2026-12-02); neighbours Iowa $0.339, Kansas $0.319, Missouri $0.328, South Dakota $0.366, Minnesota $0.356.
   The networks publish no fixed rates: Electrify America and ChargePoint both say price depends on the station and the plan (ChargePoint's owners set it).
   The DOE station data (one keyless-demo-key call) lists 338 public Nebraska stations; most carry no price, but Walmart's five Omaha DC fast sites list $0.41 to $0.43 per kWh peak and $0.29 off-peak, and one Tesla Supercharger in Lincoln lists $0.41 per kWh.
   Per-minute or per-hour billing appears only on some Level 2 sites (Blink, SWTCH).
4. **Nebraska state-average gas price: found, two sources; neither is cleanly machine-readable.**
   AAA's Nebraska page gives a daily state average ($3.3636 regular on 2026-12-02) in server-rendered HTML with no API, no CORS header and no terms of use found.
   Nebraska's Department of Water, Energy, and Environment (DWEE) publishes a weekly state and seven-city series ($3.50 regular, week of 2026-11-27) and a monthly series back to 1999, but only as PDFs, updated about weekly and monthly, with no CORS header.
   A program could read either only from a build step or a server, by scraping or PDF parsing; none of the three has a documented feed.

Counts: 4 questions; 2 answered (3, 4), 2 partly answered (1: no current source; 2: no trade-in to private-party figure); 0 corrections of wrong text, 4 updates to "not found" statements in existing notes; 9 items still unverified; 9 URLs blocked or unread.

## Results

### Question 1: how maintenance and repair cost rises with vehicle age and mileage

**Argonne National Laboratory, ANL/ESD-21/4 (April 2021, PDF created 2021-07-28 with an erratum), section 3.5.**
Source: [Comprehensive Total Cost of Ownership Quantification for Vehicles with Different Size Classes and Powertrains](https://afdc.energy.gov/files/u/publication/total_cost_of_ownership_quantification.pdf), text extracted with pdftotext; figures read from page images.
Primary (a national laboratory report), but it is a synthesis: its inputs are Edmunds True Cost to Own repair estimates (2020), the Utilimarc fleet database (2008 to 2017), YourMechanic data (Martin 2016) and the BLS Consumer Expenditure Survey.
All costs are in 2019 dollars ("we use dollar year 2019$ for all costs").

- **Repair model by age.**
  Equation 3.13: repair cost per mile in year *i* = `v * p * a_i * exp(b * x)`, with `x` the MSRP when new and `b` = 0.00002.
  The gasoline-car coefficient `a_i` "is 0 in years 1-2, 0.00333 in year 3, 0.010 in year 4, 0.0167 in year 5 and then increases by 0.00333 for each subsequent year (e.g. 0.020 in year 6)", defined for years 1 to 15.
  Multipliers from Table 3.17: vehicle type car 1.00, SUV 0.91, pickup 0.70; powertrain ICEV 1.00, HEV 0.91, PHEV 0.86, BEV 0.67, FCEV 0.67.
  The zero in years 1 and 2 reflects factory warranty coverage; the source data are the cost of a zero-deductible extended warranty minus Edmunds' estimate of provider overhead and profit, at Edmunds' assumed 15,000 miles a year.
  The report says years 1 to 5 and 6 to 10 come from different model years (2019 and 2014), and that "Further research is warranted to examine high mileage vehicles over 10 years old".
  Worked by this agent (script `gap_arith.py`): a $30,000 gasoline car gives `exp(0.6)` = 1.8221, so $0.0304 a mile in year 5 and $0.0608 in year 10; at 12,000 miles a year that is about $365 and $729 (2019$).
  **Internal inconsistency to note:** the report's own fitted curves for all vehicle types print coefficients of 0.0187 (year 5, R squared 0.80) and 0.0303 (year 10, R squared 0.85), while the stated model coefficients are 0.0167 and 0.03335; both are reported here, not reconciled.
- **Maintenance, separate from repair.**
  Table 3.16 gives a service schedule by powertrain totalling $0.101 a mile (ICEV), $0.094 (HEV), $0.090 (PHEV) and $0.060 (BEV), with tires at 50,000-mile intervals ($525) inside it; the report smooths these over five years.
  This is per mile, not rising with age except as services fall due.
- **Fleet maintenance plus repair by age (Figure 3.24, Utilimarc data, Burnham 2020).**
  Text: gasoline car, SUV and pickup costs "increase annually in a roughly linear fashion from about $0.06-$0.08 per mile in year 1 to about $0.29 to $0.34 per mile in year 15", with a weighted average of about $0.18 a mile over 150,000 miles.
  Read from the chart image (approximate, plus or minus about $0.01): fleet gasoline car about $0.07 (year 1), $0.13 (year 5), $0.21 (year 10), $0.29 (year 15); the HEV line runs below the gasoline lines until it rises sharply from year 10, "just after the 8-year hybrid powertrain warranty ends".
  The report says fleet costs are "significantly higher" than consumer data, probably because of fleet management and duty cycles, so these are an upper bound for a household car.
- **By mileage (Figure 3.25, YourMechanic data, Martin 2016b).**
  Text: costs "increase linearly from 0 to 100,000 miles, and then, perhaps counterintuitively, this trend flattens significantly for 100,000 to 200,000 miles"; average $0.144 a mile over 0 to 200,000 miles and $0.127 over 0 to 150,000; the report attributes the flattening to survival bias (cars needing costly repairs at high mileage get scrapped).
  Read from the chart image (approximate, plus or minus about $0.005): $0.056 (0 to 25,000 miles), $0.088 (25,000 to 50,000), $0.120 (50,000 to 75,000), $0.157 (75,000 to 100,000), $0.164, $0.176, $0.192, $0.200 (175,000 to 200,000).
  The YourMechanic sample is from a repair-booking service, so it leaves out cars that never visit a mechanic; the report says the sample may not be representative.
- **Consumer Expenditure Survey, scaled for mileage.**
  The report re-reads BLS's 2012 age-banded data (Pfirrmann-Powell 2014): scaling each age group's spending to equal oil-change spending (a proxy for equal miles), "The total scaled expenditures increase by about $150 for each 5-year age group through age 25", and "total annual M&R expenditures tend to decrease after vehicles reach 10 years old only because they are driven less".
  This is the report's inference from oil-change spending, not a measured per-mile figure.

**FHWA, "Cost of Owning and Operating Automobiles and Vans 1984" (Federal Highway Administration, Highway Statistics Division, 1984), Table 4, compact car.**
Source: [ROSAP copy](https://rosap.ntl.bts.gov/view/dot/72395/dot_72395_DS1.pdf); the extracted text was garbled OCR, so the figures were read from page images (PDF pages 13 and 14) and checked: the twelve yearly values sum to $4,703.28, the table's printed total.
Total repairs and maintenance, 1984 dollars, for a compact bought for $8,799 and driven 120,000 miles over 12 years in the Baltimore suburbs: year 1 $44.30 (14,500 miles), year 2 $154.40, year 3 $309.85, year 4 $307.61, year 5 $560.28, year 6 $781.46, year 7 $1,495.44, year 8 $670.30, year 9 $203.64, year 10 $92.84, year 11 $41.58, year 12 $41.58.
The shape (a peak in year 7, then falling) follows from the study's fixed 12-year life and a scheduled set of major repairs, not from observed spending, and vehicle reliability has changed since; the report itself warns against comparing editions.
Useful only as evidence of shape, not for defaults.

**Not found:** a 2025 or 2026 primary source giving maintenance and repair cost by single year of age.
Consumer Reports' 2025 member-survey tables (years 1 to 5 and 6 to 10 by brand, per search snippets, snippet only, not opened) remain unread; see Blocked.

### Question 2: gap between dealer asking price, private-party price and trade-in value

**Kelley Blue Book, "Definitions of Our Values"** ([b2b.kbb.com](https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values/), undated page, copyright 2026), raw HTML read:

- Trade-In Value is "what a consumer can expect to receive from a dealer for a trade-in vehicle assuming an accurate appraisal of condition. This value will likely be less than the Kelley Blue Book® Private Party Value because the reselling dealer incurs the cost of safety inspections, reconditioning and other costs of doing business."
- Private Party Value "is the starting point for negotiation of a used-car sale between a private buyer and seller. This is an “as is” value that does not include any warranties."
- Typical Listing Price ("Formerly known as Suggested Retail Price") "is representative of dealers’ asking prices for a used car", assumes full reconditioning and a clean title, includes "the dealers’ profit, costs for advertising, sales commissions", and "The final sale price will likely be less".
- Auction Value is the expected wholesale auction price before reconditioning, without buyer's fees.
- The page gives no percentage between these values.

**Biglaiser, Li, Murry and Zhou, "Intermediaries and Product Quality in Used Car Markets"** (working paper dated 2019-02-22; [PDF on the University of Pennsylvania economics site](https://economics.sas.upenn.edu/system/files/2019-04/S19_IO_Murry.pdf)), text extracted with pdftotext:

- Data: Pennsylvania DMV used-car transactions 2007 to 2014; 5,469,241 transactions after cleaning, 60 percent by dealers and 40 percent by private sellers; dealer purchases excluded; prices under $500 or over $50,000 dropped.
- Method: log price regressed on mileage, month and year effects, age, a dealer indicator and age-by-dealer interactions, with make-model-model-year-trim fixed effects, so the premium compares "observationally equivalent cars (same model, same model year, same trim, same odometer mileage, and vintage)".
- Result in dollars: "hump-shaped and reaches its peak at age six, at a value of between $3,500 and $4,000, depending on the specification", against an average six-year-old dealer car of "roughly $12,000"; it then falls to under $1,000 by age 20.
- Result as a ratio: "The price ratio of dealer sales over private sales is increasing in car age until age ten, with a value of approximately 2 at that age, and then flattens and decreases slightly after age ten."
- Arithmetic by this agent from the quoted text: $3,500 to $4,000 on $12,000 is 29% to 33% of the dealer price, a dealer-to-private ratio of about 1.4 to 1.5 at age 6.
- Limits: these are transaction prices, not asking prices; 2007 to 2014 in one state; the authors attribute part of the premium to dealers selling better cars, so it is not a pure markup on an identical car.
  The ratio values for each age are in a chart that was not read numerically.

**NADA Data 2025** ([2025 annual financial profile of franchised new-car dealerships](https://www.nada.org/index.php/media/4695/download), PDF, text extracted): sources of used vehicles retailed by new-car dealers in 2025 were trade-ins on new vehicles 45.4%, trade-ins on used vehicles 23.6%, auction purchases 21.9%, street purchases 9.1%, other 1.9%.
This shows most dealer used stock starts as a trade-in, but the report gives no used-vehicle gross profit per unit, so it does not size the gap.
The used average selling price chart's labels could not be matched to years reliably from the extracted text.

**Trade-in to private-party gap: not found from a primary source.**
Snippet only, not opened: Edmunds' 2025 Kia Soul appraisal page listed average trade-in $22,459 and average dealer retail $24,170 (one model, about 7%); the page refused this agent (see Blocked).
Snippet only, not opened: Autotrader said a traded car may be listed "for 15% or 20% more than their trade-in offer"; the page returned a "site is currently unavailable" body.
Searched: "difference between trade-in value private party value dealer retail price used car percent"; "Edmunds or Cox Automotive data trade-in value versus retail listing price gap average used vehicle 2025"; "study private party used car prices compared dealer retail prices same vehicle percent lower economics paper"; "NADA Data 2025 average used vehicle retail selling price gross profit per vehicle".

### Question 3: public EV charging prices in Nebraska and the Midwest

**AAA, EV Charging Prices** ([gasprices.aaa.com/ev-charging-prices](https://gasprices.aaa.com/ev-charging-prices/)), raw HTML read 2026-12-02 (response header last-modified 2026-12-02):

- "The map represents the national and state daily average per kilowatt hour cost for all commercial/public charging (Level 1, Level 2, and Level 3/DC Fast Charging). Historical EV price data is not available."
- "Today’s AAA US Average: $0.419".
- Nebraska 200 chargers, $0.367 per kWh; Iowa 984, $0.339; Kansas 845, $0.319; Missouri 2,140, $0.328; South Dakota 124, $0.366; Minnesota 1,380, $0.356; Illinois 3,472, $0.430; Colorado 3,531, $0.392.
- The average mixes Level 2 and DC fast charging and does not say whether it is weighted by sessions or chargers, or how per-minute and free sites are treated.
- Arithmetic: Nebraska is 87.6% of the U.S. average.
- No CORS header on the page; no history, so a program cannot build a trend from it.

**DOE Alternative Fuels Data Center station data** (API documented at [developer.nlr.gov](https://developer.nlr.gov/docs/transportation/alt-fuel-stations-v1/all/), which defines `ev_pricing` as "information about whether and how much users must pay to use the EVSE port").
One call with the documented public `DEMO_KEY`, 2026-12-02 18:35 UTC: `https://developer.nlr.gov/api/alt-fuel-stations/v1.json?api_key=DEMO_KEY&fuel_type=ELEC&state=NE&status=E&access=public&limit=all` returned 338 public Nebraska electric stations (saved as `gap-research-downloads/afdc/ne_elec.json`, summarised by `gap-scripts/afdc_summary.py` and `afdc_priced.py`).

- By network (stations): ChargePoint 251 (47 with DC fast), Blink 13, Tesla Supercharger 12, non-networked 8, EV Connect 8, Tesla Destination 7, Electrify America 7, SYNERGEV 5, Walmart 5, SWTCH 4, AmpUp 4, Ford Charge 4, EVgo 3, and seven networks with 1 or 2.
- The pricing field is blank for every ChargePoint, Electrify America, EVgo, EV Connect and Ford Charge record, and for 11 of 12 Tesla Supercharger records.
- Records that carry a price, with the record's last-confirmed date:
  - Walmart, Omaha, five DC fast sites (8 ports each): "$0.41 Peak / $0.29 Off-Peak per kWh" to "$0.43 Peak / $0.29 Off-Peak per kWh" (confirmed 2026-09-14).
  - Tesla Supercharger, Lincoln (8 ports): "$0.41 per kWh" (confirmed 2026-10-13).
  - Non-networked DC fast, North Platte: "$0.50 per kWh" (confirmed 2025-09-12); Beatrice: "Free" (confirmed 2025-05-12).
  - Level 2: AmpUp $0.11, $0.36 and $0.49 per kWh (confirmed 2026-10-13); SWTCH $0.40 per kWh (confirmed 2023-05-03) and "$2 per hour" (confirmed 2026-01-13); Blink "$1.00-$5.00/Hr Variable Parking Fee, $0.25/kWh Energy Fee" and "$2.00-$20.00/Hr Variable Parking Fee" (confirmed 2026-12-02); Tesla Destination sites and several others "Free".
- So per-kWh billing is in use in Nebraska on DC fast chargers; per-hour fees appear only on some Level 2 sites in these records.
- These are operator-reported text fields of uneven age, not a price survey.
- The API answered with `access-control-allow-origin: *`, but needs a key (a registered key, or `DEMO_KEY` within its limit).

**Network pages (provider's own):**

- Electrify America ([pricing page](https://www.electrifyamerica.com/pricing/), raw HTML read): "Pricing for DC fast charging is determined by charger location, your plan, and the amount of energy delivered. Real-time pricing is available in the app or at the charger."
  Pass+ members "Save about 25%"; idle fees "may be imposed"; time-of-use pricing "is available at select stations".
  No per-kWh or per-minute figure is published on the page.
- ChargePoint ([driver FAQ](https://www.chargepoint.com/drivers/support/faqs/how-much-will-it-cost-charge-my-car-who-sets-prices-charging), "Last updated: 6/16/2026"): "Stations are independently owned, and each station owner or roaming partner decides how much it costs to use their stations."
  "The price you pay at any given ChargePoint station is subject to change at any time."
- Tesla, EVgo and Walmart pages refused; see Blocked.
- Snippet only, not opened: Electrify America Pass+ $0.31 per kWh in 2026 and a non-member $0.43 from a 2020 announcement (search summary of secondary articles); Nebraska's Electrify America billing basis not confirmed.

**Answer:** a Nebraska default of $0.367 per kWh (AAA, all public charging, 2026-12-02) is available, with DC fast charging in Omaha and Lincoln listed at $0.41 to $0.43 per kWh at peak (DOE station data, confirmed September to October 2026); no network publishes a fixed Nebraska rate.

### Question 4: Nebraska state-average gas price, and whether a program can read it

**AAA Nebraska page** ([gasprices.aaa.com/?state=NE](https://gasprices.aaa.com/?state=NE)), raw HTML read 2026-12-02:

- "Today's AAA Nebraska Avg. $3.3636 Price as of 12/2/26"; regular $3.3636, mid-grade $3.6398, premium $4.1460, diesel $5.1981.
- Regular: yesterday $3.3757, week ago $3.5033, month ago $4.1642, year ago $2.6869; record high $4.7905 on 6/17/22.
- Metro averages on the same page, for example Omaha regular $3.0082.
- U.S. average $3.4961 the same day.
- For comparison (different source and geography, not averaged): EIA's Midwest (PADD 2) weekly regular was $3.187 for 2026-11-30 (in the running-costs note).
- **Machine readability:** the figures are in server-rendered HTML (no JavaScript needed), `cache-control: max-age=600`; no API or feed found; no `access-control-allow-origin` header, so a browser page on another site cannot read it.
  [robots.txt](https://gasprices.aaa.com/robots.txt) disallows only `/wp-admin/` and sets `Crawl-delay: 10`.
  The site footer links only "Contact" and "Privacy Policy" and reads "© 2025 AAA Fuel Prices • All Rights Reserved"; no terms of use were found, so whether scraping it is permitted is not established.
  Only today, yesterday, week, month and year-ago values are shown; no history.

**Nebraska DWEE weekly and monthly series** (state agency; primary):

- [Weekly Motor Fuel Prices page](https://dwee.nebraska.gov/state-energy-information/energy-statistics/fuels/motor-gasoline/weekly-motor-fuel-prices) and [Nebraska Weekly Prices for Gasoline and Diesel](https://dwee.nebraska.gov/state-energy-information/energy-statistics/fuels/motor-gasoline/nebraska-weekly-prices-gasoline-and-diesel): "This report was updated on November 30, 2026. Typically, there is a week between updates."
  Attachments are PDFs for the state and Columbus, Grand Island, Kearney, Lincoln, Norfolk, North Platte and Omaha, with yearly archives back to 2003.
- [125_Gasoline_7.pdf](https://dwee.nebraska.gov/sites/default/files/publications/125_Gasoline_7.pdf) (last-modified 2026-11-30): "Regular Unleaded Gasoline Prices for the Week of November 27, 2026": state $3.50; Columbus $3.10, Grand Island $3.63, Kearney $3.63, Lincoln $3.75, Norfolk $3.47, North Platte $3.90, Omaha $3.15.
  The note says "The state average may not equal the average of the components due to independent rounding."
- [112_Nebraska_7.pdf](https://dwee.nebraska.gov/sites/default/files/publications/112_Nebraska_7.pdf) (last-modified 2026-11-30): 2025 and 2026 weekly diesel, midgrade, premium and regular, laid out as week-of-month rows (1 to 5) by month columns, dollars to the cent; 2026 November regular weeks 1 to 4: $4.13, $3.91, $3.68, $3.50.
- [Average Monthly Retail Motor Gasoline Prices in Nebraska](https://dwee.nebraska.gov/state-energy-information/energy-statistics/fuels/motor-gasoline/average-monthly-retail-motor-gasoline-prices-nebraska) ("updated on November 3, 2026. Typically, there is a month between updates") and [97_Regular_0.pdf](https://dwee.nebraska.gov/sites/default/files/publications/97_Regular_0.pdf): monthly regular from May 1999 to October 2026 ($4.26 in October 2026, $2.85 in October 2025).
- The pages say the agency is the source ("Source: Nebraska Department of Water, Energy, and Environment, Lincoln, NE") and point readers to AAA for daily prices; they do not say how DWEE collects its figures.
  AAA's week-ago value ($3.5033) and DWEE's week of November 27 ($3.50) agree, which is consistent with, but does not show, a common source.
- **Machine readability:** `pdftotext -layout` turns the PDFs into regular whitespace tables that a parser can read; no CSV, Excel or API was found; no CORS header.
  The weekly table identifies weeks by number within the month, not by date; only the single-week PDF gives a date.
  The file names carry a numeric suffix (`_7`, `_0`); whether it changes on each upload is not known (see Still unverified), so a program would find the current link from the page.

**EIA:** no weekly Nebraska series (running-costs note, finding 2, read 2026-12-01; not re-checked).

**Answer:** yes, two sources give a Nebraska state average (AAA daily, DWEE weekly and monthly), and either can be read by a program run at build time or on a server by scraping HTML or parsing PDFs; neither offers an API, neither can be read from a browser page on another site, and AAA's reuse terms were not found.

## Corrections to existing notes

No existing text was found to be wrong.
Four "not found" statements now have answers; the integrating session may want to update them:

1. `research/2026-12-01-running-costs-data.md`, line 131.
   Old: "Not found: no primary source gave maintenance cost as a function of odometer mileage."
   New: "Argonne's 2021 TCO report (ANL/ESD-21/4, Figure 3.25) gives consumer maintenance-and-repair cost per mile by 25,000-mile interval from YourMechanic data (Martin 2016b): about $0.056 a mile at 0 to 25,000 miles rising to $0.157 at 75,000 to 100,000 and $0.200 at 175,000 to 200,000 (2019$, read from the chart)."
   Source: [ANL/ESD-21/4](https://afdc.energy.gov/files/u/publication/total_cost_of_ownership_quantification.pdf).
2. `research/2026-12-01-running-costs-data.md`, line 161.
   Old: "the README's "rising with age and mileage" needs a multiplier that no current primary source supplies."
   New: "Argonne's 2021 TCO report gives a repair cost model by age (Eq. 3.13: `v * p * a_i * exp(0.00002 * MSRP)` per mile, `a_i` 0 in years 1 and 2 rising to 0.0167 in year 5 and 0.00333 a year after), in 2019 dollars from Edmunds 2020 data; no 2025 or 2026 source was found."
   Source: as above.
3. `research/2026-12-01-running-costs-data.md`, line 192.
   Old: "a Nebraska-specific source (AAA state averages were not looked at)".
   New: "AAA's Nebraska daily state average ($3.3636 regular, 2026-12-02) and Nebraska DWEE's weekly state series ($3.50, week of 2026-11-27) exist; neither has an API or a CORS header."
   Sources: [AAA Nebraska](https://gasprices.aaa.com/?state=NE), [DWEE 125_Gasoline_7.pdf](https://dwee.nebraska.gov/sites/default/files/publications/125_Gasoline_7.pdf).
4. `research/2026-12-01-depreciation.md`, line 178.
   Old: "How large a haircut converts an asking-price curve to an expected trade-in or private-sale value? Not researched; no source found."
   New: "Partly found: dealer transaction prices exceeded private-party prices for observationally identical cars by $3,500 to $4,000 at age 6 (about 29% to 33% of the dealer price) and by a ratio of about 2 at age 10 (Pennsylvania, 2007 to 2014; Biglaiser, Li, Murry and Zhou 2019); no primary source found for the trade-in to private-party gap or for asking versus transaction price."
   Source: [Biglaiser et al. 2019](https://economics.sas.upenn.edu/system/files/2019-04/S19_IO_Murry.pdf).

The README's open threads "How maintenance rises with age and mileage" and "Whether a public EV charging price source is needed" can cite this note; the decisions stay Amelia's.

## Still unverified

- The ANL chart values (Figures 3.24 and 3.25) were read by eye from page images; the report's underlying numbers were not found in text.
  Check: look for a data appendix or spreadsheet released with ANL/ESD-21/4 on OSTI (osti.gov/biblio/1780970) or the ANL publication page.
- Whether a newer Argonne or NREL edition updates the repair coefficients: a 2023 ANL publication (publications.anl.gov/anlpubs/2023/11/179337.pdf) and NREL's 2025 Annual Technology Baseline "levelized cost of driving assumptions" page appeared in search results, not opened.
  Check: open both and search for "repair" and "age".
- Whether Biglaiser et al. was published in a journal and whether the published numbers differ from the 2019 working paper: from memory it appeared in the RAND Journal of Economics around 2020; not checked.
  Check: search the journal's site for the title.
- The dealer-to-private ratio at each age: only the text values (peak dollar premium at age 6, ratio about 2 at age 10) were read; Figure 4b was not read numerically.
  Check: render the figure page and read it, as done for the ANL figures.
- How AAA computes the EV state average (weighting, treatment of free and per-minute sites, which networks feed it): the page does not say.
  Check: AAA newsroom methodology or a press release announcing the EV charging map.
- Whether AAA's gas price pages have terms of use that allow automated reading: none linked from gasprices.aaa.com.
  Check: the terms of use on aaa.com, and whether they cover the gasprices subdomain.
- Whether DWEE's PDF file name suffix changes with each weekly upload: one snapshot only.
  Check: compare the weekly page's attachment links after the next update (expected about 2026-12-07).
- Where DWEE's weekly figures come from (its own survey or AAA/OPIS data): not stated on the pages read.
  Check: DWEE's annual State Energy Report methodology, or ask DWEE (contacting anyone is out of scope here).
- Electrify America's and EVgo's current per-kWh or per-minute rates in Nebraska: not published on the pages read or in the DOE records.
  Check: the operators' apps, which need accounts (out of scope); or a later DOE data pull if operators fill the field.

## Blocked or unread

- [Tesla Supercharging support page](https://www.tesla.com/support/charging/supercharging): HTTP 403. Mattered for Tesla's pricing basis (per kWh or per minute) in Nebraska. Not retried.
- [EVgo pricing](https://www.evgo.com/pricing/): HTTP 429. Mattered for EVgo's member and guest rates. Not retried.
- [Walmart EV charging](https://www.walmart.com/cp/ev-charging/): redirected to a "blocked" page. Mattered as the operator's own confirmation of the $0.41 to $0.43 per kWh in the DOE records. Not retried.
- [Edmunds 2025 Kia Soul appraisal value](https://www.edmunds.com/kia/soul/2025/appraisal-value): HTTP 403. Mattered because Edmunds pages list trade-in, private-party and dealer retail for the same car. Not retried.
- [Kelley Blue Book values FAQ](https://www.kbb.com/faq/values/): HTTP 403. The B2B definitions page was read instead (a different page on KBB's business site, not a substitute copy). Not retried.
- [BLS Beyond the Numbers, "Americans' aging autos" PDF](https://www.bls.gov/opub/btn/volume-3/pdf/americans-aging-autos.pdf): HTTP 403. Mattered for BLS's full age-banded tables; ANL's summary of it was used. The HTML version was not tried, to respect the refusal.
- [Autotrader, why trade value is lower than retail value](https://www.autotrader.com/car-shopping/why-trade-value-lower-retail-value-228531): HTTP 200 with a "site is currently unavailable" body. Mattered for its "15% or 20%" figure. Not retried.
- [Consumer Reports, the cost of car ownership 2025](https://www.consumerreports.org/cars/car-maintenance/the-cost-of-car-ownership-2025-a1854979198/): not attempted; the same site refused the 2026-12-01 agent (HTTP 403 on its sibling URL) and its search results title it "Your membership has expired". Mattered most of anything here: it is the only current survey of maintenance and repair by age.
- [Yahoo Autos article reporting the Consumer Reports data](https://autos.yahoo.com/ownership/articles/consumer-reports-data-reveals-sharp-190046806.html): HTTP 200 but the article body loads by script, so nothing past the headline was read; secondary in any case.
- `developer.nrel.gov`: the session's proxy could not connect (HTTP 502, host unreachable); the same documentation answered at `developer.nlr.gov`. This is a network failure, not a site refusal.
- [Francis Energy pricing](https://francisenergy.com/pricing): HTTP 404 (a guessed URL); the right page was not searched for.

API calls made (Amelia's 2026-12-02 allowance for keyless or demo-key APIs): one call to the DOE station API with `DEMO_KEY` (URL in Question 3), HTTP 200, `x-ratelimit-limit: 10`, `x-ratelimit-remaining: 8`.
The limit header (10) is lower than the documented DEMO_KEY limit ("30 requests per IP address per hour", [developer.nlr.gov rate limits](https://developer.nlr.gov/docs/rate-limits/)), and "remaining 8" after one call suggests another call from the same address in the same window (possibly another agent); not investigated.
No 429 was received.

## Deferred and open questions

All are Amelia's decisions unless marked.

1. **Maintenance default shape.**
   Whether the app's maintenance-and-repair default uses the Argonne model (maintenance schedule per mile plus the age-and-MSRP repair formula, 2019 dollars, inflated to current dollars by some index), the AAA 2026 new-car figure (11.7 cents a mile, five years) with an age multiplier, or a user input.
   If Argonne: which inflation index to bring 2019 dollars forward, and whether to use the stated coefficients or the report's fitted curves (they differ, see Question 1).
   Amelia decides.
2. **Fleet versus consumer data.**
   Whether the fleet per-mile curve (Utilimarc), which the report calls higher than consumer costs, is shown at all, for example as the "high" band. Amelia decides.
3. **Price basis for resale and the dealer-to-private gap.**
   Whether to apply a dealer-premium adjustment from Biglaiser et al. (2007 to 2014 Pennsylvania data, transaction prices) when the user buys from a dealer or sells privately, or leave it as a user input.
   This bears on the depreciation thread "Which price the defaults describe". Amelia decides.
4. **Further research on trade-in versus private-party gaps.**
   Whether to look further (for example Cox Automotive or J.D. Power reports, or reading Edmunds pages through a file Amelia saves), given that the provider pages refused this agent. Amelia decides.
5. **Public charging default.**
   Whether the app's public charging price defaults to AAA's Nebraska average ($0.367 per kWh, all public charging) or to a DC fast figure ($0.41 to $0.43 per kWh at peak from the DOE records), and whether to show a home and public split by default. Amelia decides.
6. **How public charging prices get into the app.**
   AAA's page has no API, no history and no CORS header; the DOE API needs a key and most records have no price.
   A dated settings value refreshed by hand is the option that needs neither. Bears on the platform choice (part F). Amelia decides.
7. **Nebraska gas price source.**
   Whether the gas default stays EIA Midwest weekly (the decision of 2026-12-02), or adds a Nebraska figure from AAA or DWEE as a dated, hand-refreshed value or a scraped value at build time.
   The 2026-12-02 decision recorded "better than nothing" for EIA; this finding is new information, not a reversal. Amelia decides.
8. **Scraping AAA.**
   Whether automated reading of AAA's pages is acceptable at all, given no terms were found and the footer reserves all rights. Amelia decides; the check that would inform it is in Still unverified.

Assumptions made in this note:

- That AAA's "Today's AAA US Average: $0.419" and the state figures on the EV page are of the same date as the gas figures ("Price as of 12/2/26"); the EV table itself carries no date.
- That DWEE's "Week of November 27, 2026" row is the November week 4 column in the year table (both show $3.50).

## For other parts

- Part C: ANL/ESD-21/4 section 3.5 answers the running-costs note's maintenance gap (see Corrections 1 and 2).
- Part C: DEMO_KEY is documented for the NREL/NLR developer network ("30 requests per IP address per hour", "50 requests per IP address per day"), but that is a different gateway from EIA's; it does not settle the running-costs note's EIA DEMO_KEY item.
- Part E: the Argonne repair formula is a candidate v0 fixture (for example $30,000 gasoline car: $0.0304 a mile in year 5, $0.0608 in year 10, 2019$); a test would catch using the report's fitted 0.0187 or 0.0303 in place of the stated coefficients.
- Part F: AAA (gas and EV pages) and Nebraska DWEE send no CORS header and have no API; the DOE station API sends `access-control-allow-origin: *` but needs a key; all three suit a dated settings table or a build-time step, not a browser call.
- Part B: none.

## Sources

All accessed 2026-12-02.

- https://afdc.energy.gov/files/u/publication/total_cost_of_ownership_quantification.pdf (ANL/ESD-21/4, April 2021, PDF created 2021-07-28)
- https://rosap.ntl.bts.gov/view/dot/72395/dot_72395_DS1.pdf (FHWA, Cost of Owning and Operating Automobiles and Vans 1984)
- https://rosap.ntl.bts.gov/view/dot/72400/dot_72400_DS1.pdf (FHWA 1982 edition; title page only)
- https://rosap.ntl.bts.gov/view/dot/72401/dot_72401_DS1.pdf (FHWA 1979 edition; title page only)
- https://b2b.kbb.com/kbb-vehicle-values/definitions-of-our-values/ (undated, copyright 2026)
- https://economics.sas.upenn.edu/system/files/2019-04/S19_IO_Murry.pdf (working paper dated 2019-02-22)
- https://www.nada.org/index.php/media/4695/download (NADA Data 2025 annual)
- https://www.nada.org/media/4694 (NADA Data 2026 midyear; title only read)
- https://www.nada.org/media/5008 (ATD Data 2025, trucks; not relevant)
- https://www.cargurus.com/research/articles/the-truth-about-trade-ins (2025-09-30; secondary; no gap figure)
- https://anderson-review.ucla.edu/dealers-might-not-profit-from-soaring-used-car-prices (2022-02-16; secondary; dealer profit context only, not used for a figure)
- https://gasprices.aaa.com/ev-charging-prices/
- https://gasprices.aaa.com/?state=NE
- https://gasprices.aaa.com/state-gas-price-averages/ (downloaded, not used)
- https://gasprices.aaa.com/robots.txt
- https://developer.nlr.gov/docs/transportation/alt-fuel-stations-v1/all/
- https://developer.nlr.gov/docs/rate-limits/
- https://developer.nlr.gov/docs/api-key/
- https://developer.nlr.gov/api/alt-fuel-stations/v1.json?api_key=DEMO_KEY&fuel_type=ELEC&state=NE&status=E&access=public&limit=all (one call)
- https://www.electrifyamerica.com/pricing/
- https://www.chargepoint.com/drivers/support/faqs/how-much-will-it-cost-charge-my-car-who-sets-prices-charging (last updated 2026-06-16)
- https://dwee.nebraska.gov/state-energy-information/energy-statistics/fuels/motor-gasoline/weekly-motor-fuel-prices (updated 2026-11-30)
- https://dwee.nebraska.gov/state-energy-information/energy-statistics/fuels/motor-gasoline/nebraska-weekly-prices-gasoline-and-diesel (updated 2026-11-30)
- https://dwee.nebraska.gov/state-energy-information/energy-statistics/fuels/motor-gasoline/average-monthly-retail-motor-gasoline-prices-nebraska (updated 2026-11-03)
- https://dwee.nebraska.gov/sites/default/files/publications/125_Gasoline_7.pdf (last-modified 2026-11-30)
- https://dwee.nebraska.gov/sites/default/files/publications/112_Nebraska_7.pdf (last-modified 2026-11-30)
- https://dwee.nebraska.gov/sites/default/files/publications/97_Regular_0.pdf
- Blocked or unread URLs are listed in "Blocked or unread".
