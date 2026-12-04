# Topic 1: Financing

> **Follow-up, 2026-12-02:** a verification pass settled some of this note's "Unverified" items and lists corrections to it in [2026-12-02-verify-financing-leasing.md](2026-12-02-verify-financing-leasing.md), under "Corrections to existing notes".
> Those corrections were folded into the text below on 2026-12-04, each marked "corrected 2026-12-02" or "Follow-up 2026-12-02"; the verify file keeps the full evidence.

Research for `cairns/car-shopping/README.md`, task contract v1.0, 2026-12-01.
All sources accessed 2026-12-01.
Figures are copied from the opened pages or, for the Experian Q1 2026 PDF, read from the slide images in the downloaded PDF.

## Summary

Used-car loans cost markedly more than new-car loans, and the gap widens as credit worsens: in Experian's Q2 2026 data the used-minus-new gap is about 1.9 points for super prime borrowers and about 5.5 points for subprime and deep subprime borrowers.
Experian's quarterly table (five VantageScore 4.0 tiers, new and used APRs) is the best published credit-tier table found; it lags by roughly one to two quarters (Q2 2026 data on a page dated 2026-11-13).
The Federal Reserve G.19 commercial bank series covers new cars only (60- and 72-month "most common rate", 7.54% and 7.17% for Q3 2026), so it cannot supply a used rate by itself; FRED's G.20 finance-company series has a used rate (15.92%, June 2026), but finance-company borrowers skew riskier than bank borrowers, so it is not a like-for-like used counterpart.
Lenders define "new" by a mix of model year, prior titling and odometer, and the cutoffs differ: Bank of America uses never titled and under 10,000 miles, with prior-year cars moving to used rates from July 1; Navy Federal treats 2025-and-newer cars under 30,000 miles as new-rate eligible; Direct Federal Credit Union uses current or previous model year, or untitled, or under 7,500 miles (dealer demonstrators).
Certified pre-owned is a manufacturer program defined by age and mileage (Toyota Gold: up to 6 model years and 85,000 miles; HondaTrue Certified: 2021-2026 models under 80,000 miles), and the CPO rate advantage comes from captive promotional APRs (for example Mazda 3.9% for 60 months on some 2024-2026 CPO models, very well-qualified buyers only, ended 2026-11-30).
A lender's rate sheet varies by vehicle age as well as term: a Nebraska credit union (Cobalt, rates effective 2026-11-25) runs from 4.99% for the newest cars on short terms to 10.29% for 2017-and-older cars at 49-60 months.
Typical terms are long: Experian Q1 2026 averages are 69.48 months new and 67.73 used, with about a third of loans over 72 months; Edmunds data (Q2 2026, via a secondary report) put 23.9% of new financed purchases at 84 months or longer.
0% APR offers are rare (Edmunds: 1.2% of financed new purchases in Q2 2026, via a secondary report), usually reserved for top-credit buyers, often on shorter terms (30 to 60 months in November 2026 offers), and sometimes offered instead of a cash rebate that cannot be combined with it.
Credit unions price below banks in NCUA's comparison (new 60-month: 5.44% versus 7.41%, December 2025), but NCUA has not published a 2026 quarter yet.

## Findings

### 1. How rates differ for new and used, and by how much

- Experian, Q2 2026 data, page dated 2026-11-13: the average rate is 6.35% for new cars and 11.19% for used cars ([Experian, Auto Loan Rates and Financing](https://www.experian.com/blogs/ask-experian/auto-loan-rates-financing/), dated 2026-11-13).
  That is a gap of 4.84 points (my arithmetic).
- Experian, Q2 2026, by tier, VantageScore 4.0 ([Experian, Average Car Loan Interest Rates by Credit Score](https://www.experian.com/blogs/ask-experian/average-car-loan-interest-rates-by-credit-score/), dated 2026-11-13):

  | Tier (score) | New APR | Used APR | Used minus new (my arithmetic) |
  |---|---|---|---|
  | Super prime (781 or above) | 4.41% | 6.29% | 1.88 |
  | Prime (661-780) | 6.15% | 8.81% | 2.66 |
  | Near prime (601-660) | 9.71% | 13.93% | 4.22 |
  | Subprime (501-600) | 13.52% | 19.10% | 5.58 |
  | Deep subprime (300-500) | 16.11% | 21.62% | 5.51 |

- Experian Q1 2026 report (PDF created 2026-05-26 per its metadata), slide 45 "Average loan rate": new 16.01% / 13.44% / 9.67% / 6.23% / 4.55% and used 21.77% / 19.42% / 14.03% / 8.77% / 6.30%, deep subprime to super prime ([Experian State of the Automotive Finance Market Q1 2026, PDF](https://www.experian.com/content/dam/noindex/na/us/automotive/finance-trends/2026/experian-2026-q1-2026-safm.pdf), Q1 2026 data).
  Slide 35 gives the Q1 averages over three years: new 6.85% (2024), 6.70% (2025), 6.39% (2026); used 12.36%, 11.97%, 11.43% (same PDF).
- Federal Reserve finance-company series (amount-of-finance weighted), via FRED: new car loans 6.31% and used car loans 15.92% for June 2026 ([FRED RIELPCFANNM](https://fred.stlouisfed.org/data/RIELPCFANNM), updated 2026-09-08; [FRED RIELPCFAUNM](https://fred.stlouisfed.org/data/RIELPCFAUNM), source G.20 Finance Companies, updated 2026-09-24).
  The used series is from the G.20 release, the new series is labelled G.19.
  Finance companies include captives (mostly new, prime) and subprime lenders (mostly used), so this gap overstates the new-versus-used gap for a given borrower (inference, not stated by the source).
- The G.19 commercial bank rates are for new cars only (60- and 72-month); the G.19 release has no used-car bank rate ([Federal Reserve G.19, current release](https://www.federalreserve.gov/releases/G19/current/default.htm), released 2026-11-06).
- Rates also rise with vehicle age within the used category: Cobalt Credit Union's sheet (rates effective 2026-11-25) prices by model-year band, from 4.99% (newest band, up to 48 months) through 6.74% (2020-2018 band, up to 60 months) to 10.29% (2017 and older, 49-60 months), all "as low as" with "Final rate determined by credit score, vehicle age and loan term" ([Cobalt Credit Union auto loan rates](https://cobaltcu.com/bank/loans/rates/auto-loan-rates), effective 2026-11-25).
  Caveat: the fetched table had overlapping year labels between bands (for example "2025 - 2024" under the new band and "2023 - 2022" under the 2024-2023 band), so the exact band boundaries are not reliable from this fetch; the overall pattern (older car, higher rate) is clear.
  A search snippet for the same page showed different figures (6.09% up to 65 months, 6.29% at 66-72 months) that did not appear in the fetched page: snippet only, not opened in that form; possibly an older version.
- Experian says lenders treat used cars as riskier: "used cars are more likely to have mechanical problems" ([Experian, Auto Loan Rates and Financing](https://www.experian.com/blogs/ask-experian/auto-loan-rates-financing/), 2026-11-13).

### 2. How lenders define "new", "used" and certified pre-owned

New versus used, from lenders' own pages:

- Bank of America: new rates need both "Never been titled or registered with the DMV or any other appropriate agency" and an odometer under 10,000 miles; "Any financing obtained on July 1 or after to purchase vehicles from the prior year will qualify for used auto loan rates" ([Bank of America auto loan FAQ](https://www.bankofamerica.com/auto-loans/auto-loan-faq/), undated page, copyright 2026).
  Not eligible: vehicles older than 10 calendar years, with 125,000 miles or more, or valued under $6,000 (same page).
- Navy Federal Credit Union: new-rate eligible is "2025 and newer model years with (a) under 7,500 miles, or (b) between 7,500 and 30,000 miles (late model used vehicles)"; used is "2024 and older model years or any model year with over 30,000 miles"; vehicles 20 years or older are classic or antique; vehicles with 7,500 or more miles cannot have terms over 84 months ([Navy Federal auto loan FAQs](https://www.navyfederal.org/loans-cards/auto-loans/faqs.html), undated, copyright 2026).
  The model years are hard-coded in the page text, so this cutoff moves each year (inference).
- Direct Federal Credit Union: "New Retail Autos are defined as vehicles from the current or previous model year", and a vehicle is also new "if it has not been previously titled or has fewer than 7,500 miles (i.e. dealer demonstrators)"; used is "no more than eight model years removed from the definition of new" ([Direct Federal Credit Union FAQ](https://www.direct.com/faq/what-is-considered-a-new-auto-versus-a-used-auto-vehicle-loan), undated, copyright 2026).
- Demo cars: Direct names dealer demonstrators explicitly as new; Bank of America's never-titled and under-10,000-miles test would also cover an untitled demonstrator (inference from its wording).
- Summary of the variation: the deciding factors are model year (current or previous), prior titling or registration, an odometer cap (7,500 to 30,000 miles across the three lenders above), and for Bank of America a calendar cutoff (July 1) after which a leftover prior-year car gets used rates.
- OUCU: current or prior model year with fewer than 15,000 miles; Allegacy: fewer than 5,000 miles and the current, previous or upcoming model year ("typically"); Visions FCU: its FAQ says current model year, or previous two calendar years with no more than 25,000 miles, but its December 2026 rate sheet says "Current and Previous 3 Calendar Year Vehicles" with no mileage cap (the two conflict) (corrected 2026-12-02 from pages opened; was snippet only; sources in the [verify file](2026-12-02-verify-financing-leasing.md), F9).

Certified pre-owned (manufacturer programs, not lender categories):

- Toyota: Gold Certified covers vehicles "up to six model years and 85,000 miles"; Silver covers vehicles ten or fewer model years old with 60,000 to 125,000 miles ([Toyota pressroom](https://pressroom.toyota.com/toyota-is-expanding-its-certified-used-business-heres-why/), 2024-04-05).
  Financing for certified vehicles is offered through Toyota Financial Services (same page); no rate stated.
- Honda: HondaTrue Certified "2021-2026 Vehicles* < 80,000 miles"; HondaTrue Certified EV "2024-2026 Vehicles* < 80,000 miles"; HondaTrue Used "2016-2026 Vehicles* No mileage limit" ([Honda Info Center, Certified Pre-Owned](https://www.hondainfocenter.com/certified-pre-owned-vehicles/), undated, copyright 2026).
- Mazda: CPO requires a 160-point inspection; the page states no model-year or mileage limit; it advertised 3.9% APR for 60 months on CPO 2024-2026 CX-90 and 2025-2026 CX-70 models, "very well-qualified buyers" only, through Mazda Financial Services, "Offer ends 11/30/2026" ([Mazda CPO program overview](https://www.mazdausa.com/certified-pre-owned/program-overview), offer ending 2026-11-30).
- No bank or credit union page opened has a separate CPO rate category; the three lenders above classify by year, title and mileage only.
  So a CPO car gets the lender's used (or late-model) rate unless a captive promotional rate applies (inference from the definitions above; not stated by any source).

### 3. How rates vary by credit tier, term and lender type

Credit tier: see the Experian tables in Finding 1.
The tier spread is wide: new 4.41% (super prime) to 16.11% (deep subprime), used 6.29% to 21.62% (Q2 2026, [Experian by credit score](https://www.experian.com/blogs/ask-experian/average-car-loan-interest-rates-by-credit-score/)).

Term:

- G.19 commercial bank new-car rates: 60-month 7.54% and 72-month 7.17% for Q3 2026 (preliminary); Q2 2026 7.14% and 6.97%; Q1 2026 7.53% and 7.53% ([G.19, released 2026-11-06](https://www.federalreserve.gov/releases/G19/current/default.htm)).
  In this sample the longer term was not consistently dearer: the two series move within about half a point of each other.
- Cobalt Credit Union's rates step up with term inside each age band (for example 4.99% up to 48 months, 5.24% at 49-60, 5.49% at 61-72, 5.74% at 73-84 in the newest band) ([Cobalt rates](https://cobaltcu.com/bank/loans/rates/auto-loan-rates), effective 2026-11-25).
- Experian: "Shorter repayment terms often translate to lower interest rates because they're less risky for lenders" ([Experian, Auto Loan Rates and Financing](https://www.experian.com/blogs/ask-experian/auto-loan-rates-financing/), 2026-11-13).

Lender type:

- NCUA national averages for the last Friday of 2025 (December 26, 2025): credit unions versus banks, new 48-month 5.32% versus 7.33%, new 60-month 5.44% versus 7.41%, used 36-month 5.41% versus 7.69%, used 48-month 5.53% versus 7.73% ([NCUA credit union and bank rates 2025 Q4](https://ncua.gov/analysis/cuso-economic-data/credit-union-bank-rates/credit-union-and-bank-rates-2025-q4), last modified 2026-01-15; data from S&P Global Market Intelligence).
  The note says the data were extracted "on January 15, 2025", which conflicts with the page date (probably a typo for 2026).
  NCUA's index lists no 2026 quarters yet ([NCUA rates index](https://ncua.gov/analysis/cuso-economic-data/credit-union-bank-rates), opened 2026-12-01), and the 2026 Q2 URL returned 404.
  These are reported rates (likely advertised, best-tier), not averages of loans actually made (inference; the note says only "interest rates reported by active banks and credit unions").
- Experian gives no rate by lender type, only qualitative descriptions: banks "may charge higher interest rates than credit unions and other lenders"; captives "may offer lower interest rates and other incentives"; credit unions "often provide their members with lower interest rates compared to banks"; buy here, pay here dealers typically charge more ([Experian, Auto Loan Rates and Financing](https://www.experian.com/blogs/ask-experian/auto-loan-rates-financing/), 2026-11-13).
- Market shares, Experian: 2026 (page says Q2 data) banks 27.15%, captives 26.26%, credit unions 20.38%, finance companies 16.24%, buy here pay here 9.97% (same page).
  The Q1 2026 PDF gives different total shares (banks 30.72%, credit unions 22.68%, captives 18.96%, finance companies 17.14%, BHPH/others 10.50%) and new-loan shares (captives 43.40%, banks 31.94%, credit unions 15.28%, finance companies 8.66%) ([Experian Q1 2026 PDF](https://www.experian.com/content/dam/noindex/na/us/automotive/finance-trends/2026/experian-2026-q1-2026-safm.pdf), slides 29-30).
  The two sets conflict and I cannot tell which period or definition each uses; both are reported.
- Finance companies (which include captives) averaged 6.3% on new car loans in Q2 2026, 67-month maturity, $41,705 financed ([G.19](https://www.federalreserve.gov/releases/G19/current/default.htm), 2026-11-06).
  G.19 footnote 6 says the finance-company new car loan term series "are discontinued", yet the table still shows values through Q2 2026; reported as found.
- Cox Automotive's Dealertrack index for October 2026: average contract rate 11.46% across all loans; "Contract rates rose across all lender types and channels" but no breakdown given ([Cox Automotive, October 2026 credit availability](https://www.coxautoinc.com/insights/oct-2026-cai/), published 2026-11-10).
- Dealer rate markup (dealer reserve): not found in an opened source; the CFPB page I tried returned 404 (see Blocked).

### 4. Published credit-tier rate tables and how current they are

- Experian State of the Automotive Finance Market: quarterly; five tiers by VantageScore 4.0 (super prime 781 or above (corrected 2026-12-01 by the integrating session: the page says "781 or above", not 781-850), prime 661-780, near prime 601-660, subprime 501-600, deep subprime 300-500); new and used APRs and payments ([Experian by credit score](https://www.experian.com/blogs/ask-experian/average-car-loan-interest-rates-by-credit-score/), Q2 2026 data, page dated 2026-11-13).
  Lag: the Q1 2026 PDF was created 2026-05-26 (PDF metadata); the Q2 2026 blog table is dated 2026-11-13; no Q3 2026 Experian report was found on 2026-12-01.
  So the newest table is one to two quarters old at any time.
  The PDF is under a "noindex" path and the newest report appears (search result only, not opened; see Blocked or unread) to sit behind a webinar form, so the blog page is the stable public source.
- A secondary aggregator (Auto Dealer Today, via search snippet) attributed "6.6%" new and "11.4%" used to Experian for a later quarter; snippet only, not opened, and it conflicts with Experian's own Q2 figures.
  Follow-up 2026-12-02: these match Experian's Q3 2025 averages (6.56% new, 11.40% used) as given in a search snippet, so the quarter is probably earlier, not later; snippet only, not opened ([verify file](2026-12-02-verify-financing-leasing.md), F7).
- Bankrate, NerdWallet and CNBC republish Experian tier tables; per search snippets they carry older quarters (snippet only, not opened).
- Federal Reserve G.19: no tiers; quarterly; new cars only ([G.19](https://www.federalreserve.gov/releases/G19/current/default.htm)).
  FRED mirrors it as RIFLPBCIANM72NM (72-month) with observations in February, May, August and November; latest 7.17 for 2026-08-01, last updated 2026-10-07 ([FRED RIFLPBCIANM72NM](https://fred.stlouisfed.org/data/RIFLPBCIANM72NM)).
  The G.19 rate is the "simple unweighted averages of each bank's most common rate" in the first week of the middle month of each quarter ([G.19 footnote 5](https://www.federalreserve.gov/releases/G19/current/default.htm)): a quoted rate, not an average of loans made.

### 5. Typical terms

- Experian Q1 2026 average terms: new 69.48 months, used 67.73 months (2024: 67.83 and 67.20) ([Experian Q1 2026 PDF](https://www.experian.com/content/dam/noindex/na/us/automotive/finance-trends/2026/experian-2026-q1-2026-safm.pdf), slide 35).
  Q2 2026: new 69.5, used 67.9 ([Experian, Auto Loan Rates and Financing](https://www.experian.com/blogs/ask-experian/auto-loan-rates-financing/), 2026-11-13).
- Q1 2026 term distribution, new: 1-48 months 10.04%, 49-60 18.12%, 61-72 36.28%, 73-84 32.22%, 85+ 3.33%; used: 10.88%, 17.65%, 39.92%, 30.14%, 1.40% ([Experian Q1 2026 PDF](https://www.experian.com/content/dam/noindex/na/us/automotive/finance-trends/2026/experian-2026-q1-2026-safm.pdf), slide 47).
- By tier, Q1 2026: super prime new loans are shortest (65.03 months); prime new 72.54; used ranges 65.81 to 68.87 (same PDF, slide 46).
- Edmunds Q2 2026, as reported by GM Authority (secondary): 23.9% of financed new-vehicle purchases at 84 months or longer, average term 70.4 months, average APR 7.0%, average amount financed $44,156, average payment $777 ([GM Authority](https://gmauthority.com/blog/2026/07/new-car-buyers-stretching-out-loans-at-record-levels-in-q2-2026/), 2026-07-02).
- Cox Automotive: share of loans over 72 months 31.1% in October 2026 ([Cox Automotive](https://www.coxautoinc.com/insights/oct-2026-cai/), 2026-11-10).
- Lender limits seen: Navy Federal caps terms at 84 months for vehicles with 7,500 or more miles ([Navy Federal FAQs](https://www.navyfederal.org/loans-cards/auto-loans/faqs.html)); Cobalt marks its 73-84 month rows with a footnote reading "79 - 84 months financing available on loans exceeding $25,000 only" (the page does not say whether 73-78 months needs $25,000; corrected 2026-12-02, [verify file](2026-12-02-verify-financing-leasing.md), correction 2) and limits 2017-and-older cars to 60 months ([Cobalt rates](https://cobaltcu.com/bank/loans/rates/auto-loan-rates)).

### 6. 0% APR versus cash rebate

- CFPB: "In general, only consumers with the highest credit scores qualify for 0% financing offers"; incentives "may include 0% APR auto loans and manufacturer cash rebates"; these deals "often require you to pay back the loan in a relatively short period of time, such as 36 months" ([CFPB, shopping for an auto loan](https://www.consumerfinance.gov/ask-cfpb/what-should-i-consider-when-shopping-for-an-auto-loan-en-781/), last reviewed 2024-01-30, modified 2025-01-29).
- November 2026 offers (secondary, CarEdge, published 2026-11-08): 0% terms of 30 to 62 months (for example Chevrolet Silverado 1500 0% for 60 months; Jeep Wrangler 36 months; Chrysler Pacifica Select 30 months); the 2026 Nissan Pathfinder 0% for 60 months "cannot be combined with the $5,000 Retail Holiday Cash offer, so buyers choose one" ([CarEdge](https://caredge.com/guides/every-black-friday-0-apr-offer-2026), 2026-11-08).
- How common: Edmunds put 0% loans at 1.2% of financed new-vehicle purchases in Q2 2026, as reported by GM Authority ([GM Authority](https://gmauthority.com/blog/2026/07/new-car-buyers-stretching-out-loans-at-record-levels-in-q2-2026/), 2026-07-02; secondary).
  Edmunds' own release could not be read (403, see Blocked).
- The comparison itself (my framing, not from a source): option A finances (price minus rebate) at an outside APR; option B finances the full price at 0% over the promotional term, usually shorter.
  Comparing totals of payments alone ignores timing; comparing at the user's opportunity-cost rate (the savings rate already in the README) is the consistent way, and the shorter 0% term raises the monthly payment even when it lowers total cost.

### 7. Refinancing

Out of scope per the contract; not researched.

## Implications for the app

- **Tier table default (Finding 1, 4):** ship Experian's Q2 2026 five-tier table (new and used APRs) as the credit-tier source, with the quarter and page date shown in the app.
  For conservative / typical / generous, one option is: typical = the tier's Experian average; conservative = the next-worse tier's rate; generous = the next-better tier's rate (or a credit-union style rate for the top tier).
  This is a suggestion for Amelia; Experian publishes averages only, no ranges within a tier.
- **Used spread when using the Fed rate (Finding 1, 4):** G.19 has no used-car rate, so the "Fed average plus or minus a spread" option needs a separate used adder.
  Default the adder from the Experian tier gap (about 1.9 points super prime, 2.7 prime, 4.2 near prime, about 5.5 subprime and deep subprime, Q2 2026), not from the G.20 finance-company used rate, which reflects a riskier borrower mix.
- **Fed series to use (Finding 4):** FRED RIFLPBCIANM72NM (72-month) and RIFLPBCIANM60NM (60-month), quarterly observations; label them "most common rate quoted by banks", not an average borrower rate.
  The 72-month series (7.17%, August 2026) sits above Experian's prime new average (6.15%, Q2 2026), so the app should show which base is in use.
- **Vehicle age as an input to rate (Finding 1, 2):** add a "lender class" step: given model year, mileage and titled status, classify the car as new-rate eligible or used.
  Default rule could follow the common pattern (current or previous model year, never titled, under about 7,500 to 10,000 miles = new), with a note that lenders differ and the user can override.
  For used cars, consider an optional age surcharge (a lender sheet like Cobalt's rises 0.4 to 1.25 points from the 2022-2021 band to the 2020-2018 band at similar terms, and 1.75 points from the 2024-2023 band (corrected 2026-12-02, [verify file](2026-12-02-verify-financing-leasing.md), correction 1), and to about 8.6-10.3% for 2017 and older); flag it as an example from one lender, not a national figure.
- **CPO (Finding 2):** treat CPO as used for rate purposes by default, with an optional "captive CPO promotional APR" hand-entry field; store CPO eligibility rules only as help text, since they vary by brand and change yearly.
- **Term defaults (Finding 5):** default 72 months for new and used (the modal 61-72 bucket in Q1 2026), offer 36 to 84 months; show the 84-month share as context.
  Allow terms to be capped by the rate source (0% offers are 30 to 62 months).
- **0% versus rebate (Finding 6):** add an "incentive" input with two mutually exclusive options per car: promotional APR with its own term, or cash rebate; compute both and show the cheaper at the user's opportunity-cost rate, plus the payment difference.
  The tax treatment of the rebate (whether tax is on the price before or after the rebate) belongs to topic 3 and changes the comparison.
- **Refresh cadence (Finding 4):** Experian updates quarterly with a one- to two-quarter lag; FRED quarterly; NCUA quarterly but currently stalled at 2025 Q4.
  A quarterly hand refresh of a small settings table is enough; record the source quarter beside each number.
- **Lender type (Finding 3):** add an optional "lender type" note rather than a formula; the only numeric lender-type data found (NCUA, end of 2025) shows credit unions about 2 points below banks on quoted rates, and that is not tier-specific.

## Unverified

- That banks and credit unions apply their ordinary used rates to CPO cars (no CPO-specific category seen on three lender pages); a check of two or three more lender rate pages for "certified" categories would settle it.
  Follow-up 2026-12-02 (F1): still open; it holds for six lender pages now, but a snippet says Columbia Credit Union gives a 0.25% CPO discount (its PDF returned 429).
- That the G.20 finance-company used rate overstates the new-versus-used gap for a given borrower because of borrower mix; settled by Federal Reserve G.20 methodology notes on the composition of finance-company receivables.
  Follow-up 2026-12-02 (F2): partly settled; G.20 covers "most of the captive and non-captive finance companies", but nothing describes the borrowers' credit mix, so that part is still an inference.
- That NCUA's credit union and bank rates are advertised or best-tier rates rather than averages of loans made; settled by reading S&P Global's methodology for the rate survey NCUA cites.
  Follow-up 2026-12-02 (F3): partly settled; they are voluntarily reported offered rates on retail products, not averages of loans made; whether they are best-tier is still open.
- The exact Cobalt Credit Union model-year band boundaries (the fetched table had overlapping labels); settled by opening the page in a browser.
  Follow-up 2026-12-02 (F4): settled; the overlapping labels are in the page itself, and the section headings ("New 2026 & New/Used 2025", "Used 2024 - 2023", "Used 2022 - 2021", "Used 2020 - 2018", "Used 2017 and older") are the bands.
  The page's own $823.60 loan example does not match its stated 9.89% APR, so it is not a test case.
- The Cobalt figures in a search snippet (6.09% up to 65 months; 6.29% at 66-72 months) versus the fetched page; settled by the same browser check.
  Follow-up 2026-12-02 (F5): still open; neither figure is on the current page, probably an older version; the verify pass suggests dropping the snippet.
- Whether the Experian Q2 2026 lender market shares (banks 27.15%, captives 26.26%) and the Q1 2026 PDF shares (banks 30.72%, captives 18.96%) measure the same thing; settled by the Q2 2026 Experian report's own slide, which sits behind a webinar form.
  Follow-up 2026-12-02 (F6): still open; experian.com refused the verify agent (403).
- Experian's Q3 2026 averages (a secondary snippet said 6.6% new and 11.4% used); settled when Experian posts its Q3 2026 report.
  Follow-up 2026-12-02 (F7): still open; no Q3 2026 report found, and the snippet's figures look like Q3 2025 (see the Experian finding above).
- Edmunds' own Q2 and Q3 2026 figures (0% share, 84-month share, APRs) as opposed to GM Authority's report of them; settled by reading Edmunds' release, which blocked this agent.
  Follow-up 2026-12-02 (F8): still open (blocked); a snippet gives Edmunds Q3 2026 as $44,664 financed, $787 a month at 7.0% new, and used $30,703 over 70.4 months at 10.6%; snippet only, not opened.
- Definitions of new at Visions FCU, OUCU and Allegacy (snippet only); settled by opening their pages.
  Follow-up 2026-12-02 (F9): settled; the definitions finding above now quotes the pages, including Visions FCU's two conflicting pages.
- How dealers mark up rates on dealer-arranged financing (dealer reserve) and typical size; settled by a current CFPB page or the CFPB's auto finance supervisory materials.
  Follow-up 2026-12-02 (F10): mechanism settled from the CFPB (the lender's "buy rate", and "dealer markup" above it, shared with the dealer; the CFPB's 2013 bulletin was disapproved by Congress in 2018, Public Law 115-172); typical size not found in a primary source.

## Blocked or unread

- https://www.edmunds.com/press/new-car-financing-records-pile-up-in-q3-as-buyers-borrow-more-and-stretch-loans-longer-according-to-edmunds.html: HTTP 403.
  Would have given Edmunds' Q3 2026 APRs, 0% share and 84-month share from the source.
- https://www.navyfederal.org/loans-cards/auto-loans/auto-rates.html: HTTP 403.
  Would have given a large national lender's new and used rates by term.
- https://www.cadillac.com/certified-pre-owned/offers: HTTP 403.
  Would have given a second captive CPO APR offer.
- https://www.consumerfinance.gov/ask-cfpb/what-is-the-difference-between-dealer-arranged-and-bank-financing-en-835/: HTTP 404 (URL guessed from a link mentioned on the CFPB page; the real URL was not found).
  Would have covered dealer rate markup.
- https://ncua.gov/analysis/cuso-economic-data/credit-union-bank-rates/credit-union-and-bank-rates-2026-q2: HTTP 404 (page does not exist yet).
- https://www.experian.com/automotive/auto-credit-webinar-form?cmpid=auto_blog: not opened (a form, which the contract forbids submitting); the Q2 2026 Experian report is behind it.

## Deferred and open questions

- Refinancing was left out per the contract.
- Which mapping from Experian tier averages to conservative / typical / generous the app should use (next-worse / own / next-better tier, or a fixed spread): Amelia to decide.
- Whether the app classifies a car as new-rate or used-rate eligible by a default rule (model year, titled status, mileage) or simply asks the user: Amelia to decide.
- Whether to include a used-car age surcharge, and from what source, given that only one lender's sheet was read: Amelia to decide.
- Whether to show NCUA credit-union-versus-bank figures at all while NCUA's latest quarter is 2025 Q4: Amelia to decide.
- Whether the Fed option uses the 60-month or 72-month G.19 series, or matches the series to the user's term: Amelia to decide.
- How often to refresh the tier table (quarterly by hand is suggested): Amelia to decide; this is the README's open thread "Credit-tier rate table".
- Whether the app should model dealer rate markup (a dealer quoting above the lender's buy rate): Amelia to decide, after the dealer-reserve item under Unverified is checked.
- Whether a cash rebate reduces the taxable price in Nebraska: topic 3 (Nebraska taxes and fees).

## For other topics

- Topic 3 (Nebraska taxes and fees): whether Nebraska sales tax applies to the price before or after a manufacturer cash rebate; it changes the 0% versus rebate comparison.
- Topic 5 (running costs and data feeds): FRED series IDs relevant to financing are RIFLPBCIANM72NM, RIFLPBCIANM60NM, RIELPCFANNM and RIELPCFAUNM; G.19 notes that the Data Download Program's preformatted packages retire on 2027-03-31 and the DDP page on 2027-07-01.
- Topic 2 (leasing): Experian's Q1 2026 PDF has lease slides (payments, terms, EV leases, slides 22-26), not read for this topic.

## Sources

All accessed 2026-12-01.

- [Federal Reserve G.19 Consumer Credit, current release (2026-11-06)](https://www.federalreserve.gov/releases/G19/current/default.htm)
- [Experian State of the Automotive Finance Market Q1 2026, PDF](https://www.experian.com/content/dam/noindex/na/us/automotive/finance-trends/2026/experian-2026-q1-2026-safm.pdf)
- [Experian, Average Car Loan Interest Rates by Credit Score](https://www.experian.com/blogs/ask-experian/average-car-loan-interest-rates-by-credit-score/)
- [Experian, Auto Loan Rates and Financing for 2026](https://www.experian.com/blogs/ask-experian/auto-loan-rates-financing/)
- [NCUA, credit union and bank rates 2025 Q4](https://ncua.gov/analysis/cuso-economic-data/credit-union-bank-rates/credit-union-and-bank-rates-2025-q4)
- [NCUA, credit union and bank rates index](https://ncua.gov/analysis/cuso-economic-data/credit-union-bank-rates)
- [FRED RIFLPBCIANM72NM data](https://fred.stlouisfed.org/data/RIFLPBCIANM72NM)
- [FRED RIELPCFAUNM data](https://fred.stlouisfed.org/data/RIELPCFAUNM)
- [FRED RIELPCFANNM data](https://fred.stlouisfed.org/data/RIELPCFANNM)
- [Bank of America auto loan FAQ](https://www.bankofamerica.com/auto-loans/auto-loan-faq/)
- [Navy Federal auto loan FAQs](https://www.navyfederal.org/loans-cards/auto-loans/faqs.html)
- [Direct Federal Credit Union, new versus used auto](https://www.direct.com/faq/what-is-considered-a-new-auto-versus-a-used-auto-vehicle-loan)
- [Cobalt Credit Union auto loan rates](https://cobaltcu.com/bank/loans/rates/auto-loan-rates)
- [Toyota pressroom, certified used expansion](https://pressroom.toyota.com/toyota-is-expanding-its-certified-used-business-heres-why/)
- [Honda Info Center, Certified Pre-Owned Vehicles](https://www.hondainfocenter.com/certified-pre-owned-vehicles/)
- [Mazda CPO program overview](https://www.mazdausa.com/certified-pre-owned/program-overview)
- [CFPB, what should I consider when shopping for an auto loan](https://www.consumerfinance.gov/ask-cfpb/what-should-i-consider-when-shopping-for-an-auto-loan-en-781/)
- [CarEdge, every Black Friday 0% APR offer 2026 (secondary)](https://caredge.com/guides/every-black-friday-0-apr-offer-2026)
- [GM Authority, Edmunds Q2 2026 loan data (secondary)](https://gmauthority.com/blog/2026/07/new-car-buyers-stretching-out-loans-at-record-levels-in-q2-2026/)
- [Cox Automotive, October 2026 credit availability](https://www.coxautoinc.com/insights/oct-2026-cai/)
