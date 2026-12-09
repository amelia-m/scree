# Research: late depreciation, sedan and luxury, asking-to-sale discount, mileage baseline (agent C)

Car-shopping first pass after the 2026-12-09 answers, task contract v1.0 (2026-12-09), part C.
Done 2026-12-09 by a Claude Code research agent (Claude Opus 5.5).
All sources read 2026-12-09 unless stated.
Builds on `2026-12-01-depreciation.md`, `2026-12-02-gap-research.md`, `2026-12-02-verify-depreciation-running.md` and `2026-12-05-c-value-running.md`, and does not repeat them.
Quotations and figures marked "raw" were read from the page or PDF itself (curl, then tags stripped or `pdftotext`); figures marked "search summary" came only from a WebSearch summary and are unconfirmed.
Raw copies are in `_scratch/agents/c/dl/` (not committed).

## Question

Amelia's 2026-12-09 answers (`2026-12-09-open-questions-answers.md`) that this note serves:

- More papers (Storchmann, BEA): "Yes research it. Identify things you can't access that I might be able to fetch".
- Late depreciation rate: "Warn now, add later (Recommended)".
- Sedan/luxury: "Research further".
- Asking-to-sale discount: "Research it".
- Mileage baseline: "research including a check of the bls article (but also other sources). likely we'll make it switchable but provide user info on options based on the research".

Plus the contract's item 5: does AAA 2026 "Your Driving Costs" give each category's average price?

## Summary

1. **Late-years rate.** Neither Storchmann (2004) nor BEA gives a usable late-years rate for one US car.
   Storchmann's abstract (raw, Springer) reports geometric depreciation as a good approximation with an OECD average of 31% a year, far above any US figure in hand; the full text is paywalled.
   BEA's auto profile (1925-97 methodology, Table B, raw) accelerates with age (implied 25% to 52% a year at ages 7 to 12, my arithmetic) and rests on the NADA wholesale trade-in guide, the opposite of the BLS series, which slows after age 6.
   The best candidate remains the BLS chart: ages 7 to 10 average 7.6% a year (geometric mean, my arithmetic from the rates in `2026-12-01-depreciation.md`).
2. **Sedan and luxury.** iSeeCars' 2026 resale-value pages (raw) give segment averages of 5-year resale value: small cars 66.4%, midsize cars 58.8%, large cars 55.5%, luxury large cars 47.5%.
   Luxury small and luxury midsize pages answered 429 (stopped).
   These are asking prices against MSRP, so they cannot be used as is; ranked against the existing bands they map small cars to slower, midsize and large cars to typical, and luxury large to faster.
3. **Asking-to-sale discount.** No primary source with a national figure was found.
   The one peer-reviewed study located (Huang 2020, Journal of Economics and Management Strategy) estimates unobserved haggling discounts but its numbers are behind a paywall (the publisher answered 403).
4. **Mileage baseline.** The BLS article refused this agent again (403, the site's own "Access Denied" page), so the BLS series' implied mileage stays unknown.
   Other sources: NHTS 2022 household vehicles 14,200 miles a year (DOE, raw); NHTSA's 2006 schedule 14,231 miles at age 1 and 13,649 averaged over ages 1 to 5 (raw); FHWA 2024 13,735 miles per licensed driver and 11,071 per registered vehicle (raw); Nebraska about 14,300 miles per licensed driver in 2024 (my arithmetic from two Nebraska state tables, raw).
5. **AAA 2026 category prices.** No: the 2026 brochure and fact sheet (raw) give no price by category, only "The average weighted MSRP of a new car in the study is $39,376."

## Findings

### 1. Storchmann (2004) and the BEA auto profile, for a late-years rate

**Storchmann (2004).**

- Springer's article page (raw) carries the abstract, which RePEc lacks: "This paper refers to used automobile prices and generates depreciation data for a sample of 54 car models from 30 countries. We found the following results:(1) Overall, geometric depreciation appears to be a good approximation to real depreciation rates. (2) Depreciation rates are significantly lower in developing countries than in industrialized countries. (3) When using corrected prices the depreciation rates increase substantially. The average depreciation in OECD countries is 31%, whereas in non-OECD countries it is about 15%." ([Springer, DOI 10.1023/B:PORT.0000037087.10954.72](https://link.springer.com/article/10.1023/B:PORT.0000037087.10954.72), read 2026-12-09).
  This confirms the 2026-12-02 snippet ("about 31% a year for OECD countries"), which was until now unconfirmed.
- The page says "This is a preview of subscription content"; the method, the age range and whether 31% is a nominal or "corrected" rate were not read.
- Bearing on the late-years question: an average geometric rate of 31% a year cannot be a late-years rate for the US curve (the BLS fit's yearly rate is 12.5% and its late ages run 5% to 10%).
  Whether the paper reports rates by age is unknown until the full text is read.

**BEA auto profile.**

- BEA, "Fixed Assets and Consumer Durable Goods in the United States, 1925-97" (September 2003), Table B "Depreciation Schedules for Autos, Computers, and Computer Peripherals", "[In values relative to the price of a new asset]", Automobiles, All years (raw): age 1 0.8208, 2 0.5890, 3 0.4862, 4 0.4063, 5 0.3258, 6 0.2414, 7 0.1811, 8 0.1280, 9 0.0749, 10 0.0363, 11 0.0184, 12 0.0092, 13 and later 0.0000 ([BEA Fixed Assets 1925-97](https://www.bea.gov/sites/default/files/methodologies/Fixed-Assets-1925-97.pdf), read 2026-12-09).
  The table itself was already quoted in `2026-12-02-verify-depreciation-running.md`; what follows is new.
- Implied yearly rates (my arithmetic, `1 - v[t] / v[t-1]`): age 1 17.9%, 2 28.2%, 3 17.5%, 4 16.4%, 5 19.8%, 6 25.9%, 7 25.0%, 8 29.3%, 9 41.5%, 10 51.5%, 11 49.3%, 12 50.0%.
  The rate rises with age, the opposite of the BLS series (23.9% in the first year, 11% to 14% through age 6, 5% to 10% after).
- Source data (raw, same PDF): "For autos, the profiles are derived from new car prices and used car prices (from the National Automobile Dealer Association's Official Wholesale Used Car Trade-In Guide) for a sample of models."
  The PDF is dated 2003; whether BEA has since revised the auto profile was not checked.
- **A nuance on the 2026-12-02 and 2026-12-05 notes (not a contradiction of any decided default).**
  Those notes call this "a cohort profile" that includes retirements, citing the 2013 BEA rates table's note 2.
  That note (raw) is general: "Except for missiles and nuclear fuel rods, where an explicit retirement pattern and distribution of service lives is used, the BEA depreciation profiles are for an entire cohort of assets of a given type" ([BEA depreciation rates, 2013](https://apps.bea.gov/national/pdf/BEA_depreciation_rates.pdf), read 2026-12-09).
  The 2003 methodology's auto section (raw) describes a physical inventory method in which survivors are counted separately: "survival rates for each year of original registration are estimated using annual Polk tabulations of car registrations by model year", and stocks are "obtained by multiplying the number of business autos and consumer autos for each year of original sale by the corresponding deflated unit values, which are then adjusted for age, according to the estimated depreciation profile."
  Read literally, that applies the profile to surviving cars, which would make it a per-car value profile; but a profile that reaches zero at age 13 does not look like the resale value of a surviving car.
  I cannot settle which reading is right from these two documents.
  Either way the practical conclusion of the 2026-12-05 note stands: the BEA profile is not a usable late-years rate (it is 1990s or older wholesale guide data, and it accelerates where current US data slow).
- Sliker (BEA working paper, version of July 17, 2018) is about one model (Ford Windstar vans) at wholesale auctions; its abstract (raw) says "As-if-new prices fall fast (over 10 percent a year, on average)" and that service flows decline "in a manner similar to one long assumed by the U.S. Bureau of Labor Statistics" ([BEA, Sliker 2018](https://www.bea.gov/sites/default/files/papers/Sliker%20Windstar%20Depreciation%20WP.pdf), read 2026-12-09).
  It gives no late-years resale rate for a car and is not a candidate.

**The BLS series as the late-years candidate.**

- From the BLS rates already recorded in `2026-12-01-depreciation.md` (chart "Annual depreciation rates by automobile age": 11.4% at age 6, 8.7% at 7, 9.9% at 8, 6.9% at 9, 4.9% at 10, 10.3% at 11 and over), my arithmetic gives a geometric mean of 7.6% a year over ages 7 to 10 and 8.4% over ages 6 to 10.
- The BLS chart data page refused this agent today (403, [autos-chart-1](https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm)), so these rates were not re-read; they rest on the 2026-12-01 reading.

### 2. Sedan and luxury depreciation

- iSeeCars "Best Resale Value Small Cars for 2026" (raw): "The Civic's resale value puts it 10.5 percent above the resale value average for small cars, which is 66.4 percent" ([iSeeCars small cars](https://www.iseecars.com/resale-value/small-cars), read 2026-12-09).
- iSeeCars "Best Resale Value Midsize Cars for 2026" (raw): "the resale value average for midsize cars, which is 58.8 percent" ([iSeeCars midsize cars](https://www.iseecars.com/resale-value/midsize-cars), read 2026-12-09).
- iSeeCars "Best Resale Value Large Cars for 2026" (raw): "the resale value average for large cars, which is 55.5 percent" ([iSeeCars large cars](https://www.iseecars.com/resale-value/large-cars), read 2026-12-09).
- iSeeCars "Best Resale Value Luxury Large Cars for 2026" (raw): "the resale value average for luxury large cars, which is 47.5 percent" ([iSeeCars luxury large cars](https://www.iseecars.com/resale-value/luxury-large-cars), read 2026-12-09).
  **Conflicting figure:** a search summary on 2026-12-09 quoted an iSeeCars page as putting the luxury large car average at 46.7%, undated; the page read today says 47.5% under a "for 2026" heading.
  Both are given; the 47.5% is the one read from the page.
- In each case "percent above" is a difference in percentage points (76.9 minus 66.4 is 10.5; 68.5 minus 58.8 is 9.7), so the averages are 5-year resale value as a share of MSRP; 5-year depreciation is 33.6% (small), 41.2% (midsize), 44.5% (large) and 52.5% (luxury large).
- Method (raw, luxury hub page): "iSeeCars analyzed over 3 million vehicles to calculate the resale value for each model after 5 years. The resale value for a given model is based on the difference between the new car MSRP and the equivalent 5 year-old used car price for the model", and the value retention score uses "statistical analysis and prediction of 5-year depreciation from MSRP", "using US Bureau of Labor Statistics data to adjust for inflation" ([iSeeCars luxury cars](https://www.iseecars.com/resale-value/luxury-cars), read 2026-12-09).
  The "used car price" is not defined on the page; the 2026 study page describes its own measure as used asking price (`2026-12-01-depreciation.md`), so I assume these pages are asking-price based too (not checked).
- These resale pages (3 million vehicles, "prediction") are a different product from the "cars that hold their value" study (950,000 cars, 41.8% overall); for the Honda Civic the two give 75.5% resale (resale page) against 22.9% depreciation, i.e. 77.1% retained (study).
- The sedans hub page and the luxury hub page (raw) list only each category's top five models, no hub-level average ([iSeeCars sedans](https://www.iseecars.com/resale-value/sedans), [iSeeCars luxury cars](https://www.iseecars.com/resale-value/luxury-cars), read 2026-12-09).
  Top of the luxury small and midsize lists from those hubs: Lexus RC 300 75.4%, Lexus IS 350 71.6%; Lexus LC 500 68.8%, Lexus ES 350 64.8%, Cadillac CT5 58.4%.
- The luxury small cars and luxury midsize cars pages answered 429 (rate limit); I stopped and did not retry ([luxury small cars](https://www.iseecars.com/resale-value/luxury-small-cars), [luxury midsize cars](https://www.iseecars.com/resale-value/luxury-midsize-cars)).
- **Mapping to the decided bands (my arithmetic).**
  The bands' 5-year retention is slower 54.0%, typical 45.1%, faster 37.5% (`(1 - d1) * (1 - d)^4` with the values in `R/settings.R`).
  Scaling each iSeeCars segment by its ratio to the study's overall retention (58.2%) and applying that to the typical band gives: small cars 51.5%, midsize 45.6%, large 43.0%, luxury large 36.8%.
  So small cars sit between typical and slower, midsize and large cars at typical, and luxury large at faster.
  Caveat: the ratio divides a resale-page average by a study average, two iSeeCars products with different samples; it is a ranking aid, not a measurement.

### 3. Discount from listing (asking) price to sale price

- Huang, "When to haggle, when to hold firm? Lessons from the used-car retail market", Journal of Economics and Management Strategy (2020), DOI 10.1111/jems.12385.
  An excerpt on vLex (raw) says the model's demand system "is estimated using data with only list prices, and the unobserved price discounts are also recovered in the estimation", and that "The estimated unobserved discounts are of similar magnitudes to those found in previous field experiments and in the actual buying experiences at the haggling dealerships" ([vLex excerpt](https://law-journals-books.vlex.com/vid/when-to-haggle-when-855598798), read 2026-12-09).
  The excerpt gives no figure; the publisher page answered 403 ([Wiley](https://onlinelibrary.wiley.com/doi/abs/10.1111/jems.12385)).
- Cox Automotive's September 2026 used inventory report (raw) gives the average used listing price, "$27,235 in September", with 49 days' supply ([Cox Automotive](https://www.coxautoinc.com/insights/used-vehicle-inventory-september-2026/), read 2026-12-09); it gives no transaction price, so no listing-to-sale gap.
- Edmunds' Q3 2026 used-car figures (3-year-old cars sold for an average $32,039, 65.9% of original MSRP) are from a search summary only; Edmunds answered 403 to this agent ([Edmunds Q2 2026 used car report](https://www.edmunds.com/car-news/insights-q2-2026-used-car-report.html) refused; the Q3 figure was seen only in syndicated news snippets).
  These are transaction prices against MSRP, not against the asking price, so they do not size the discount either.
- Snippet-only figures, unconfirmed: dealers cut asking prices 2.5% in a month (OAV.io via Auto Remarketing, which answered 403); private-party asking prices fell 6.1% July to mid-October 2026 against 3.9% for dealers (forcar.org, 403); Edmunds seller advice "If you want to get $18,000 for the car, you should list the car at around $21,000" (search summary of an edmunds.com page, not opened), which would be about a 14% gap from list but is advice, not data.
  Price cuts while listed are not the same as the negotiated gap at sale.
- Earlier evidence still stands: dealer transaction prices exceed private-party prices for identical cars (Biglaiser, Li, Murry and Zhou 2019, `2026-12-02-gap-research.md`).

### 4. Mileage baseline (15,000 miles a year now)

- **BLS article.** `https://www.bls.gov/opub/mlr/2024/article/a-consumption-measure-for-automobiles.htm` answered 403 with BLS's own "Access Denied" page ("Automated retrieval programs (commonly called "robots" or "bots") can ...", raw) on 2026-12-09; stopped.
  So whether the BLS series implies a yearly mileage, and what it is, remains unknown.
- **NHTS 2022 (via DOE).** "According to the 2022 National Household Travel Survey, diesel vehicles averaged 17,500 annual miles and gasoline vehicles averaged 14,100 miles. ... electric vehicles averaged 12,400 miles. For all household vehicles, the average was 14,200 in 2022." (raw, [DOE FOTW #1337, 2024-04-08](https://www.energy.gov/cmei/vehicles/articles/fotw-1337-april-8-2024-diesel-vehicles-traveled-more-miles-other-household), read 2026-12-09).
- **NHTSA mileage by age.** NHTSA, "Vehicle Survivability and Travel Mileage Schedules", DOT HS 809 952, S. Lu, January 2006, Table 7, passenger car estimated VMT from the 2001 NHTS (raw): age 1 14,231, 2 13,961, 3 13,669, 4 13,357, 5 13,028, 6 12,683, 7 12,325, falling to 9,249 at 15 ([NHTSA DOT HS 809 952](https://crashstats.nhtsa.dot.gov/Api/Public/ViewPublication/809952), read 2026-12-09).
  My arithmetic: 13,954 averaged over ages 1 to 3, 13,649 over ages 1 to 5.
  This is 2001 survey data; the newer CAFE rulemaking schedules were not read.
- **FHWA, Our Nation's Highways 2026.** "In 2024, dividing the 3.3 trillion miles traveled by the 298 million registered vehicles gives 11,071 miles per vehicle"; per-vehicle use peaked "in 1998 at 12,211 miles per vehicle" (raw, [ONH 2026 vehicles](https://www.fhwa.dot.gov/policyinformation/pubs/our_nations_highways_2026/vehicles.cfm), read 2026-12-09).
  "In 2024, licensed drivers traveled an average of 13,735 miles"; per driver it fell from "the 2005 peak of about 15,000 miles" (raw, [ONH 2026 drivers](https://www.fhwa.dot.gov/policyinformation/pubs/our_nations_highways_2026/drivers.cfm), read 2026-12-09).
  Both are all-vehicle miles (trucks included) divided by a count, not a car owner's mileage.
- **FHWA VM-1, 2024.** The table refused this agent (403, "Access Denied", [VM-1 2024](https://www.fhwa.dot.gov/policyinformation/statistics/2024/vm1.cfm)); a search summary gave 10,812 miles for light-duty short-wheelbase vehicles in 2024 (unconfirmed).
- **Nebraska.** Nebraska DWEE "Motor Vehicle Miles Traveled in Nebraska" (raw): annual total 21,829 million miles in 2024 and 22,085 million in 2025 ([DWEE 72b](https://dwee.nebraska.gov/sites/default/files/publications/72b.pdf), read 2026-12-09).
  Nebraska DMV "Motor Vehicle Licensed Drivers" (raw): 1,526,820 in 2024 and 1,550,838 in 2025 ([Nebraska DMV](https://dmv.nebraska.gov/sites/default/files/doc/data/mvDLstats1960_2025.pdf), read 2026-12-09).
  My arithmetic: about 14,300 miles per licensed driver in 2024 and 14,240 in 2025.
  This counts all vehicles on Nebraska roads (trucks and out-of-state traffic included), so it overstates a resident's car mileage by an unknown amount.
  A search summary offered "around 11,100 miles per driver" for Nebraska from an assumed 1.97 million drivers; the DMV table shows about 1.53 million, so that estimate is wrong.
- **Conventions in cost tools.** AAA's depreciation and mileage adjustment use 15,000 miles a year ("Depreciation for mileage under or over 15,000 miles annually averaged over 5 years", raw, [AAA brochure 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf), read 2026-12-09); EPA's fuel cost uses 15,000 (`2026-12-01-running-costs-data.md`).
- **Size of the stake (my arithmetic).** With AAA's rates of 8.38 cents a mile below and 9.68 above, moving the baseline by 1,000 miles a year changes the yearly value adjustment by $84 to $97; by 1,500 miles, $126 to $145.

### 5. Does AAA 2026 give each category's average price?

- No.
  The 2026 brochure (PDF created 2026-09-09, 3 pages, raw) says "Please note the figures in each vehicle category are the average costs for five top-selling 2026 models selected by AAA", and contains no price, MSRP or model list for any category (searched the extracted text for "price", "MSRP" and "model").
- The 2026 fact sheet (raw) gives one price: "The average weighted MSRP of a new car in the study is $39,376", and finance "Based on a 5-year loan, with 15% down, at the national average interest rate" ([AAA fact sheet 2026](https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf), read 2026-12-09).
  The 2025 brochure has no category prices either (same text search, [AAA brochure 2025](https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf)).
- A category price could in principle be backed out of each category's finance charge, but the rate ("the national average interest rate") is not stated, so the result would rest on an assumption; not recommended.
- So AAA's category depreciation can only become a percentage at the weighted average: $4,422 a year over 5 years on $39,376 is 56.2% (my arithmetic, matching the 2026-12-05 note).

## Recommendation (the agent's, for Amelia to confirm)

1. **Late-years rate (decided: warn now, add later).**
   When it is added, use the BLS chart's own late rates, about 7.6% a year from age 7 (geometric mean of ages 7 to 10), not Storchmann or BEA.
   Storchmann's 31% is an all-ages OECD average and BEA's profile accelerates on 1990s wholesale data; neither describes the late years of one US car.
   Re-read the BLS rates and the meaning of "age 0" from the article before fixing the number (see Sources Amelia might fetch).
2. **Sedan and luxury.**
   Do not add new sedan or luxury numbers; map segments onto the three decided bands as a hint: small car to "slower", midsize and large car to "typical", luxury large car to "faster", and luxury small or midsize left to "typical" with a note until their pages are read.
   Reason: the only segment averages found are iSeeCars asking-price averages, and the band mapping uses them only for ranking, which survives the asking-versus-trade-in difference better than their levels would.
3. **Asking-to-sale discount.**
   Keep the haircut input at 0 by default (the decided curve is already expected sale value near trade-in, so it needs no haircut), and offer it only when a user enters an asking-price-based figure, with help text that says no reliable national figure exists.
   No default number can be given from the evidence found; Huang (2020) is the one source that might give one.
4. **Mileage baseline.**
   Make it switchable with three options, default 15,000:
   - "15,000 miles a year (AAA and EPA convention)", default, because AAA's mileage rates are defined around it and AAA's trade-in depreciation at 15,000 (56.2% at 5 years) agrees with the BLS-based typical band (54.9%) within about a point, which suggests the band does not assume much lower mileage (an inference, not a check).
   - "About 14,000 miles a year (typical newer car: NHTS 2022 household vehicles 14,200; NHTSA's schedule 13,650 over a car's first 5 years)".
   - "Custom".
   Draft help text: "Depreciation is adjusted for how far you drive compared with a reference mileage. Cost studies such as AAA's use 15,000 miles a year; U.S. household vehicles averaged about 14,200 miles in 2022 (National Household Travel Survey), and new cars are driven more than old ones (about 14,200 in the first year, falling to about 13,000 by year 5, NHTSA). Pick the reference that matches the depreciation figure you are using; if you are unsure, leave it at 15,000. Each 1,000 miles a year of difference changes the estimate by roughly $85 to $95 a year."
   The question raised by the 2026-12-06 code review (whether the BLS series implies about 12,000 miles) stays open until the BLS article is read; nothing found points to 12,000 for new or nearly new cars.
5. **AAA category prices.** None published; keep AAA category figures in dollars and do not convert them to percentages except at the weighted average.

## Unverified

- That the BLS series' implied yearly mileage is near 15,000 rather than 12,000: inferred only from AAA and BLS 5-year losses agreeing within a point. Check: the BLS Monthly Labor Review article's data section.
- The BLS late-age rates (ages 6 to 11+) used for the 7.6% candidate: not re-read today (403). Check: the chart data page or the article.
- That iSeeCars' resale pages use asking prices: assumed from the 2026 study's stated method; the resale pages say only "used car price". Check: iSeeCars' methodology page for the resale-value rankings.
- The luxury small and luxury midsize segment averages: not read (429). Check: open the two pages.
- The 46.7% luxury large figure seen in a search summary: source page and date unknown. Check: the luxury large page's history, or ask whether an older page version said 46.7%.
- Whether BEA has revised its auto profile since the 2003 methodology, and whether the profile is per surviving car or per cohort (the two BEA documents read differently). Check: BEA's current "Fixed Assets" methodology (the post-2003 edition) and its auto section.
- Storchmann's age pattern, method and whether the 31% uses corrected prices: abstract only. Check: the full text.
- FHWA VM-1 2024 light-duty short-wheelbase 10,812 miles: search summary only. Check: the VM-1 table.
- Edmunds Q3 2026 used-car figures ($32,039; 65.9% of MSRP): syndicated snippets only. Check: Edmunds' Q3 2026 used car report.
- Price-cut figures (OAV.io 2.5%, forcar.org 6.1% and 3.9%) and the Edmunds "$21,000 to get $18,000" advice: snippets only. Check: the pages themselves.
- That Nebraska's per-driver figure overstates a resident's car mileage: inferred from the DWEE table counting all traffic recorded on state roads. Check: DWEE's or NDOT's description of the series.

## Sources Amelia might fetch

Each refused this agent or is paywalled; why it matters is given.

- BLS, "A consumption measure for automobiles", Monthly Labor Review 2024: https://www.bls.gov/opub/mlr/2024/article/a-consumption-measure-for-automobiles.htm (403 on 2026-12-09, again).
  Settles the BLS series' mileage (the baseline question), the "age 0" meaning and the late-age rates that the late-years candidate rests on.
  Its chart data: https://www.bls.gov/opub/mlr/2024/highcharts/data/autos-chart-1.stm (403).
- Storchmann (2004), Transportation 31(4): https://link.springer.com/article/10.1023/B:PORT.0000037087.10954.72 (subscription).
  Would show whether it reports rates by age, which is the only way it could inform a late-years rate.
- Wykoff (1970), "Capital Depreciation in the Postwar Period: Automobiles", Review of Economics and Statistics 52(2), 168-172 (record: https://ideas.repec.org/a/tpr/restat/v52y1970i2p168-72.html; full text not linked there, likely JSTOR).
  Classic US age-price study; optional.
- Fraumeni (1997), "The Measurement of Depreciation in the U.S. National Income and Product Accounts", Survey of Current Business, July 1997 (cited by BEA as the source of its profiles; I did not find a working URL, one guessed URL on apps.bea.gov returned "Page Not Found").
  Would say whether the auto profile is per car or per cohort; optional, since BEA is not a candidate either way.
- Huang (2020), "When to haggle, when to hold firm? Lessons from the used-car retail market", Journal of Economics and Management Strategy, DOI 10.1111/jems.12385: https://onlinelibrary.wiley.com/doi/abs/10.1111/jems.12385 (403).
  The only source found that estimates the discount from list price at used-car dealers.
- Edmunds Q3 2026 used car report (Edmunds answered 403; the Q2 page is https://www.edmunds.com/car-news/insights-q2-2026-used-car-report.html).
  Transaction prices against MSRP by age; a cross-check on the curve, not the haircut.
- iSeeCars luxury small and luxury midsize pages: https://www.iseecars.com/resale-value/luxury-small-cars and https://www.iseecars.com/resale-value/luxury-midsize-cars (429).
  The two missing luxury segment averages.
- FHWA Highway Statistics 2024, Table VM-1: https://www.fhwa.dot.gov/policyinformation/statistics/2024/vm1.cfm (403).
  Light-duty vehicle miles per vehicle, to confirm the 10,812 snippet.
- Auto Remarketing (OAV.io price cuts): https://www.autoremarketing.com/ar/retail/dealers-asking-for-2-5-less-on-used-vehicles-than-they-were-a-month-ago/ (403), and forcar.org: https://forcar.org/blog/private-sellers-cut-prices-faster/ (403).
  Low value: asking-price cuts, not sale discounts.

## Sources

Read raw on 2026-12-09 unless marked.

- https://link.springer.com/article/10.1023/B:PORT.0000037087.10954.72 (abstract)
- https://ideas.repec.org/a/kap/transp/v31y2004i4p371-408.html (no abstract)
- https://www.bea.gov/sites/default/files/methodologies/Fixed-Assets-1925-97.pdf
- https://apps.bea.gov/national/pdf/BEA_depreciation_rates.pdf
- https://www.bea.gov/sites/default/files/papers/Sliker%20Windstar%20Depreciation%20WP.pdf
- https://www.iseecars.com/resale-value/sedans
- https://www.iseecars.com/resale-value/luxury-cars
- https://www.iseecars.com/resale-value/small-cars
- https://www.iseecars.com/resale-value/midsize-cars
- https://www.iseecars.com/resale-value/large-cars
- https://www.iseecars.com/resale-value/luxury-large-cars
- https://law-journals-books.vlex.com/vid/when-to-haggle-when-855598798 (excerpt)
- https://www.coxautoinc.com/insights/used-vehicle-inventory-september-2026/
- https://www.energy.gov/cmei/vehicles/articles/fotw-1337-april-8-2024-diesel-vehicles-traveled-more-miles-other-household
- https://crashstats.nhtsa.dot.gov/Api/Public/ViewPublication/809952
- https://www.fhwa.dot.gov/policyinformation/pubs/our_nations_highways_2026/vehicles.cfm
- https://www.fhwa.dot.gov/policyinformation/pubs/our_nations_highways_2026/drivers.cfm
- https://dwee.nebraska.gov/sites/default/files/publications/72b.pdf
- https://dmv.nebraska.gov/sites/default/files/doc/data/mvDLstats1960_2025.pdf
- https://newsroom.aaa.com/wp-content/uploads/2026/09/8-YDC-Brochure_2026-1.pdf
- https://newsroom.aaa.com/wp-content/uploads/2026/09/AAA_YDC-Fact-Sheet_2026.pdf
- https://newsroom.aaa.com/wp-content/uploads/2025/09/AAA-Brochure-Your-Driving-Cost-9.2025.pdf
- Refused or not found (see above): bls.gov article and chart data (403), fhwa.dot.gov VM-1 2024 (403), edmunds.com (403), onlinelibrary.wiley.com (403), autoremarketing.com (403), forcar.org (403), iseecars.com luxury small and midsize (429), nhts.ornl.gov 2009 age table (page shell only, no data), apps.bea.gov guessed Fraumeni URL (not found).
- Search summaries only (WebSearch, 2026-12-09): FHWA VM-1 10,812; Edmunds Q3 2026; OAV.io; forcar.org; Edmunds seller advice; iSeeCars luxury large 46.7%.

## Confirmed later on 2026-12-09 (from pages Amelia saved)

From the BLS article "A consumption measure for automobiles" (Monthly Labor Review, 2024) and its chart 1 data page, both saved by Amelia on 2026-12-08 (SingleFile):
- Chart 1, "Depreciation rate for new automobiles", by age: 0, 23.9; 1, 11.3; 2, 10.8; 3, 14.0; 4, 13.7; 5, 13.1; 6, 11.4; 7, 8.7; 8, 9.9; 9, 6.9; 10, 4.9; 11+, 10.3 (percent a year). Constant geometric rates: new 12.1, used 10.3. "The date range for this dataset is from the second quarter of 1996 to the first quarter of 2022."
  These match the rates already recorded in `2026-12-01-depreciation.md`, so the 7.6% a year late rate (geometric mean of ages 7 to 10) stands.
- The article: "After 5 years, the depreciation rate declines to 5 percent by 10 years of age", and "After 10 years of age, we assume the automobile follows constant geometric depreciation because of the limited sample size of old automobiles" (which is why 11+ shows 10.3, the used-car constant rate, not a measured late rate).
- Mileage: the article does not state a yearly mileage. Its only mileage item is the share of mileage for business use, used to adjust market values. So whether the BLS rates assume a mileage stays unknown; the mileage baseline recommendation above does not depend on it.
