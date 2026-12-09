# Verify: financing and leasing (part A)

Follow-up to task contract v1.0 (car shopping cost comparer, follow-up work), part A, 2026-12-02.
Agent: Claude Code (Claude Opus 5.5).
Targets: the "Unverified" sections of `cairns/car-shopping/research/2026-12-01-financing.md` (10 items, F1 to F10 below) and `cairns/car-shopping/research/2026-12-01-leasing.md` (10 items, L1 to L10).
All sources accessed 2026-12-02 unless stated.
Every quoted figure or wording below was read from a raw download (curl, then `pdftotext -layout` or a small HTML-to-text script), not from a WebFetch summary; WebFetch was not used.
Raw downloads, their text conversions and the fetch log (`fetchlog.txt`, with HTTP status and UTC time) are in `_scratch/followups/verify-financing-leasing/downloads/`; scripts are in `_scratch/followups/verify-financing-leasing/scripts/`.
The downloads and scripts named here stayed in the session's scratch folder and were not committed, so they are not in this repository.
Search-result text that I did not open is labelled "snippet only, not opened".

## Summary

Of the 20 unverified items, 5 are settled (F4, F9, L5, L6, L10), 6 are partly settled with the rest still open (F2, F3, F10, L4, L7, L9), and 9 are still open (F1, F5, F6, F7, F8, L1, L2, L3, L8).
Four corrections to existing notes are listed below (all in the financing note); one leasing item (L5) turned out to describe a different product.

- The federal lease credit route ("leasing loophole") is confirmed from IRS pages: lessors of clean vehicles could claim the 45W commercial credit depending on tax ownership, and 45W (like 30D) "is not available for vehicles acquired after Sept. 30, 2025" (L10).
- Dealer rate markup on loans is confirmed from the CFPB: the lender gives the dealer a "buy rate" and the dealer may charge more, sharing the extra interest; the CFPB's 2013 guidance on it was disapproved by Congress in 2018 (Public Law 115-172) (F10).
  No primary source for a typical markup size, or for money factor markup on leases, was found (F10, L9).
- The Ford "$475 disposition fee" snippet is real but belongs to Ford Options balloon financing contracts, not Ford leases; Ford does not publish its lease disposition fee (L5).
- GM Financial's 2025 Chevrolet lease-end guide says "a disposition fee of up to $395"; its 2026 GMC guide gives no amount; the "$495" snippet was not found in either (L6).
- Hyundai Motor Finance's lease-end kit (a 2018 document, hosted on a dealer's server) says "$400" disposition fee; Honda pages refused this agent (L3, L4).
- Lender definitions of "new" are confirmed for OUCU (current or prior model year, under 15,000 miles), Allegacy (under 5,000 miles, current, previous or upcoming model year) and Visions FCU, whose FAQ and current rate sheet disagree (two versus three previous calendar years) (F9).
- NCUA's credit union and bank rates come from a dataset described as "voluntarily" provided rates on "retail products offered to the general public": offered rates, not averages of loans made; whether they are best-tier rates is still open (F3).
- Cobalt's overlapping year labels are in the page source itself, not a fetch artifact; the section headings define the bands (F4).
  The financing note's "about 1.75 points from the 2022-2021 band to the 2020-2018 band" is wrong by the page's own figures (0.4 to 1.25 points); 1.75 is the gap from the 2024-2023 band.
- The "6.6% new, 11.4% used" Experian snippet the financing note attributed to a later quarter matches Experian's Q3 **2025** figures (6.56% and 11.40%) in a search snippet; snippet only, not opened (F7).
- Experian, Edmunds, J.D. Power, Honda and the Congressional Research Service all refused this agent (403), so the items that depend on them stay open.

## Results

### Financing (financing note, "Unverified", lines 153 to 162)

#### F1. Banks and credit unions apply ordinary used rates to CPO cars

Status: still open (one more lender checked; one possible counterexample seen in a snippet).

- Metro Credit Union (Massachusetts) prices by model-year band ("New/Used 2022-2026", "Used 2019-2021", "Used 2017-2018"), says "New vehicles have 5,000 miles or less", and has no certified pre-owned row ([Metro CU vehicle loan rates](https://metrocu.org/vehicle-loan-rates), "Accurate as of March 11, 2026").
- Visions FCU, OUCU and Allegacy pages opened for F9 also show no CPO rate category (see F9 for sources).
- Possible counterexample, snippet only, not opened: a search summary said Columbia Credit Union's rate sheets (April and September 2025) give a 0.25% discount for a CPO vehicle bought at a same-brand dealership; the PDF returned HTTP 429, so this is unconfirmed.
- Searched: "credit union auto loan rates "certified pre-owned" rate category new used CPO rate table".
  Oregon State CU and Elevations CU returned 403 (see Blocked).
- So the claim holds for every lender page actually opened (now six), but a single lender discount would make it "usually", not "always".
  Check that would settle it: Amelia opens Columbia Credit Union's current vehicle loan rate sheet in a browser and looks for the CPO discount line.

#### F2. The G.20 finance-company used rate overstates the new-versus-used gap because of borrower mix

Status: partly settled (composition sourced; borrower credit mix still an inference).

- The G.20 release says its finance company terms-of-credit series "Covers most of the captive and non-captive finance companies" and that the "series of finance company car loan terms included in previous releases are discontinued" ([Federal Reserve G.20, release date November 16, 2026](https://www.federalreserve.gov/releases/g20/current/default.htm), footnote 5).
- Its latest used car loan rate is 15.9% for 2026 Q2 (maturity 66 months, amount financed $24,118 in the prior column), and new car loans 6.3% for 2026 Q2 (same page); these agree with the financing note's FRED figures.
- Nothing on the page describes the borrowers' credit scores, so "riskier borrower mix" is still an inference.
  Check that would settle it: a Federal Reserve or Experian breakdown of finance-company used-car loans by credit tier (Experian's SAFM report has lender-type by tier slides, but experian.com refused this agent today).

#### F3. NCUA's credit union and bank rates are advertised or best-tier rates, not averages of loans made

Status: partly settled.

- The NCUA page says: "Data extracted by NCUA from S&P Global Market Intelligence databases (https://www.spglobal.com/marketintelligence) on January 15, 2025. The data represent interest rates reported by active banks and credit unions for the last Friday of the quarter (December 26, 2025)." ([NCUA, credit union and bank rates 2025 Q4](https://ncua.gov/analysis/cuso-economic-data/credit-union-bank-rates/credit-union-and-bank-rates-2025-q4), re-read 2026-12-02; the "2025" extraction year still conflicts with the December 2025 data, as the note says).
- The underlying S&P data (formerly RateWatch) is described by UC Irvine Libraries as: "Data is provided voluntarily and focuses on retail products offered to the general public", "Point in time rates for standard, custom, and special products" ([UC Irvine Libraries, RateWatch Scholar historical data, About](https://guides.lib.uci.edu/ratewatch-scholar-historical-data/about-access), last updated 2026-09-11; a library guide, secondary).
- Settled part: these are offered (quoted) rates for retail products, not averages of loans actually made.
- Open part: whether the reported rate is the best-tier ("as low as") rate.
  Searched: "S&P Global Market Intelligence RateWatch methodology advertised rates auto loan survey tier" and a second RateWatch query; no methodology document turned up, and Michigan State's library page answered with a bot wall (see Blocked).
  Check that would settle it: S&P Global's RateWatch product documentation, which is behind a customer login, or a question to NCUA.

#### F4. Cobalt Credit Union's model-year band boundaries

Status: settled, with a correction (see Corrections 1 and 2).

- The overlapping labels are in the page's own HTML, not a fetch problem: for example the "New 2026 & New/Used 2025" section has rows labelled "2025 - 2024", and the "Used 2024 - 2023" section has rows labelled "2023 - 2022" ([Cobalt Credit Union auto loan rates](https://cobaltcu.com/bank/loans/rates/auto-loan-rates), "Rates effective as of December 02, 2026"; raw HTML saved as `cobalt.raw`).
  A browser would show the same labels.
- The section headings are the bands: "New 2026 & New/Used 2025", "Used 2024 - 2023", "Used 2022 - 2021", "Used 2020 - 2018", "Used 2017 and older"; the row labels look like left-over text and should not be used.
- Rates on today's page, by section (APR as low as, before the 0.50% loyalty discount):
  New 2026 and new/used 2025: up to 48 months 4.99%, 49-60 5.24%, 61-72 5.49%, 73-84 5.74%.
  Used 2024-2023: the same four rates.
  Used 2022-2021: up to 48 5.49%, 49-60 6.24%, 61-66 6.49%, 67-72 6.74%.
  Used 2020-2018: up to 60 6.74%, 61-66 6.89%, 67-72 7.14%.
  Used 2017 and older: up to 36 8.59%, 37-48 8.64%, 49-60 10.29%.
- The figures the financing note quotes (4.99%, 5.24%, 5.49%, 5.74%, 6.74%, 10.29%) are unchanged, although the effective date moved from 2026-11-25 to 2026-12-02.
- The page's own loan example is internally inconsistent: "$30,000 loan with a 48-month term and 9.89% APR is $823.60", but the standard formula gives $759.29; $823.60 needs about 14.25% at 48 months (`scripts/arith.py`).
  It should not be used as a test case.

#### F5. Cobalt figures in a search snippet (6.09% up to 65 months; 6.29% at 66-72 months)

Status: still open.

- Neither figure is in today's raw HTML (searched `cobalt.raw` for "6.09" and "6.29"; no match), and today's page has no 65- or 66-month break.
- The likeliest explanation is an older version of the page, but checking that needs an archived copy, which the contract rules out.
  Check that would settle it: none available without an archive; suggest dropping the snippet from the note.

#### F6. Whether Experian's Q2 2026 lender shares and the Q1 2026 PDF shares measure the same thing

Status: still open (blocked).

- experian.com refused this agent today: the Q1 2026 PDF that the research agent read yesterday returned HTTP 403 to a plain curl download, so I did not try other experian.com pages.
  The Q2 2026 report is still behind a webinar form, which the contract forbids submitting.
  Check that would settle it: Amelia opens the Q2 2026 report (via the form) and reads the lender-share slide's title and footnote.

#### F7. Experian's Q3 2026 averages (a secondary snippet said 6.6% new and 11.4% used)

Status: still open, with a likely explanation.

- A search on 2026-12-02 found no Experian Q3 2026 report; the newest Experian figures in results were Q2 2026 (6.35% new, 11.19% used, matching the note).
- The same search summary gave Experian's Q3 **2025** figures as 6.56% new and 11.40% used, which round to the snippet's 6.6% and 11.4% (snippet only, not opened; the Q3 2025 PDF is on experian.com, which refused this agent).
  So the "later quarter" snippet in the financing note (line 101) is probably Q3 2025, an earlier quarter, not a later one.
  Check that would settle it: Amelia opens Experian's Q3 2025 SAFM PDF or the Auto Dealer Today article in a browser.

#### F8. Edmunds' own Q2 and Q3 2026 figures

Status: still open (blocked).

- Edmunds refused the research agent yesterday (403); I did not retry it.
- Snippet only, not opened: a search summary attributed to Edmunds Q3 2026 a new-car average of $44,664 financed, $787 a month at 7.0% APR, and used loans of $30,703 over 70.4 months at 10.6% APR.
  Check that would settle it: Amelia opens Edmunds' Q3 2026 press release in a browser.

#### F9. Definitions of "new" at Visions FCU, OUCU and Allegacy

Status: settled, with a conflict at Visions (see Corrections 3).

- OUCU: "New vehicle rate is for the current model year or prior model year with fewer than 15,000 miles" ([OUCU new auto loans](https://oucu.org/borrow/vehicle-loans/auto-loans/new-auto-loans), undated).
  Matches the snippet.
- Allegacy: "A vehicle with fewer than 5,000 miles from the current, previous, or upcoming model year typically qualifies as a new car for financing" ([Allegacy, new vehicle loans](https://allegacy.org/personal/vehicle-loans/new), undated).
  The snippet's "under 5,000 miles" is right but incomplete: the model-year condition is part of it.
- Visions FCU FAQ: a vehicle qualifies for the new vehicle rate if it is "The current model year, or" "Previous two calendar years with no more than 25,000 miles" ([Visions FCU FAQ, new vehicle qualification](https://visionsfcu.org/faq/loans/new-vehicle-qualification), undated).
- Visions FCU rate sheet, rates effective December 1 to December 31, 2026: "New Auto, Truck + Motorcycle: Current and Previous 3 Calendar Year Vehicles" at 5.99% up to 84 months, and "Used Auto, Truck + Motorcycle: Model Years Up to 7 Calendar Years" at 6.99% up to 75 months ([Visions FCU auto rates](https://visionsfcu.org/auto-rates)).
  The two Visions pages conflict (two versus three previous years; the rate sheet names no mileage cap); both reported.
  A Visions education article that a search summary said treats the newest four model years as new regardless of mileage returned 403 (see Blocked).

#### F10. How dealers mark up rates on dealer-arranged financing, and typical size

Status: partly settled (mechanism and legal status sourced; typical size not found).

- CFPB, March 2013: in indirect lending "the lender provides the dealer with an interest rate that the lender will accept for a given consumer", and "Often, indirect auto lenders allow the dealer to charge the consumer an interest rate that is costlier for the consumer than the rate the lender gave the dealer. This increase in rate is typically called "dealer markup." The lender shares part of the revenue from that increased interest rate with the dealer." ([CFPB auto finance factsheet, March 2013, PDF](https://files.consumerfinance.gov/f/201303_cfpb_march_Auto-Finance-Factsheet.pdf)).
- CFPB examination procedures, August 2019: the "buy rate" "establishes the minimum interest rate at which the finance company is willing to purchase the retail installment sales contract executed between the consumer and the dealer" ([CFPB automobile finance examination procedures, August 2019, PDF](https://files.consumerfinance.gov/f/documents/201908_cfpb_automobile-finance-examination-procedures.pdf), footnote 8).
- The CFPB's 2013 bulletin on markup (Bulletin 2013-02) was disapproved by Congress and has "no force or effect" ([Public Law 115-172, May 21, 2018, govinfo PDF](https://www.govinfo.gov/content/pkg/PLAW-115publ172/pdf/PLAW-115publ172.pdf)).
  So no federal rule now caps markup (inference from the disapproval; I found no later federal cap, but did not search state law).
- Typical size: not found in a primary source.
  Searched: "consumerfinance.gov dealer markup "dealer reserve" indirect auto lending bulletin buy rate" and "consumerfinance.gov ask-cfpb dealer arranged financing dealer may add to interest rate markup".
  The Congressional Research Service brief IF11192 (2019), which may give figures, returned 403 (see Blocked); a mirror copy of it was not used.
  Check that would settle it: Amelia opens CRS IF11192 in a browser, or the CFPB consent orders from 2013 to 2016, which set markup caps for individual lenders.

### Leasing (leasing note, "Unverified", lines 133 to 151)

#### L1. J.D. Power describes a residual as "the projected wholesale value of a vehicle at a future date"

Status: still open; a conflicting primary definition found.

- J.D. Power was not fetched: jdpower.com refused the research agent yesterday (403), so I treated the site as refusing.
  A search summary on 2026-12-02 again gave the same wording from J.D. Power's ALG award information page (snippet only, not opened).
- The CFPB defines residual value differently: "The residual value is the projected market value of the vehicle at the end of the lease, which is used in calculating the amount the consumer would have to pay to purchase the vehicle at the end of the lease term" ([CFPB auto finance examination procedures, August 2019](https://files.consumerfinance.gov/f/documents/201908_cfpb_automobile-finance-examination-procedures.pdf), footnote 9).
  The two do not strictly conflict (a lessor may forecast a wholesale market value), but "wholesale" is not confirmed from a source I opened.
  Check that would settle it: Amelia opens the J.D. Power ALG award information page in a browser.

#### L2. LeaseGuide's "most vehicles have residual values between 45% and 60% for a 36-month lease"

Status: still open.

- The URL the research agent opened (`https://www.leaseguide.com/?p=8713`) now redirects to the LeaseGuide home page (title "LeaseGuide | lease calcualtor", canonical link to the home page; the word "residual" appears once in the whole page), so the article is not at that address.
- A search summary on 2026-12-02 again attributed the sentence to that page, with values "compiled from J.D. Power's 2025 ALG Residual Value Awards and other industry sources as of May 2025" (snippet only, not opened).
  Check that would settle it: find the article's current URL on LeaseGuide in a browser; it is a secondary source either way.

#### L3. Captive acquisition fees of $595 to $1,195; Honda $595 and Hyundai $650

Status: still open.

- automobiles.honda.com returned 403; the Honda dealer offer page found by search (Team Honda, Baton Rouge, 2026 Ridgeline) returned 404.
- Snippet only, not opened: a search summary quoted a Honda dealer disclaimer for a 2025 Accord with "net capitalized cost includes $595 acquisition fee".
- No source for Hyundai's $650 acquisition fee turned up; the Hyundai Motor Finance documents opened for L4 do not state an acquisition fee.
  Check that would settle it: Amelia opens a current national lease offer disclaimer on honda.com and hyundaiusa.com in a browser.

#### L4. Honda $0.20 a mile over 10,000; Hyundai $0.20 over 7,500 and $400 disposition fee; Hyundai purchase option = residual + $300; RAV4 at 10,000 miles

Status: partly settled (Hyundai disposition fee only).

- Hyundai Motor Finance's "Lease-End Kit": "If you decide to return your vehicle without purchasing or leasing a new vehicle through Hyundai Finance, you will be charged a $400 disposition (turn-in) fee, unless otherwise limited by state law", and a loyalty reward "covers your Disposition Fee, up to $400" if the customer leases or finances a new Hyundai through Hyundai Finance within 60 days ([HMF Lease-End Kit, PDF on a dealer's server](https://pictures.dealer.com/sheehyhyundaiofwaldorf/a8438de60a0e0ca3664f2f8fa4ed6a09.pdf), PDF created 2018-07-27; a captive lender's document hosted by a dealer, so its currency is not confirmed).
- An older HMF document (PDF created 2015-01-10) defines the purchase option as "a fixed price plus a predetermined purchase option fee" without an amount ([HMF lease-end guide, PDF on a dealer's server](https://pictures.dealer.com/midislandhyndai/c57fc5980a0e0acc61dd701f41818eba.pdf)); so the $300 purchase option fee is still unconfirmed.
- Honda overage, Hyundai overage and the RAV4 mileage base: not confirmed (honda.com 403; toyota.com refused the research agent yesterday and was not retried).
  Snippet only, not opened: a Honda dealer disclaimer gave "$.15/mile over 10,000 miles/year for vehicles with MSRP less than $30,000, and $.20/mile" for MSRP of $30,000 or more; if right, Honda's overage depends on MSRP.
  Check that would settle it: the same manufacturer offer disclaimers, opened in a browser.

#### L5. Ford disposition fee of $475

Status: settled; the snippet described a different product.

- Ford's $475 fee is for Ford Options balloon retail installment contracts, not leases: "When you return your vehicle to Ford Credit in fulfillment of the final payment, you will owe a disposition fee of $475 to cover the cost of preparing your vehicle for resale or auction" ([Ford Credit, Ford Options](https://www.ford.com/finance/finance-options/ford-options), undated; near-identical wording, "disposal fee" rather than "disposition fee", in the [Ford Options Renewal Guide PDF](https://www.ford.com/finance/content/dam/ford64/us/pdf/lease-end/FordOptions_RenewalGuide.pdf), which calls it a "$475 disposal fee").
- Ford's lease guides (retail and commercial Red Carpet Lease) say only that "A disposition fee applies to returned vehicles, if disclosed on the Lease Agreement", with no amount ([Ford Credit Lease Renewal Guide PDF](https://www.ford.com/finance/content/dam/ucl/brandsites/pdf/FordCredit_LeaseRenewalGuide_US.pdf); [Ford commercial Red Carpet Lease renewal guide PDF](https://www.ford.com/finance/content/dam/ford64/us/pdf/commercial/retail-financing/LRG%20-%20U.S.%20Commercial%20Red%20Carpet%20Lease%20(RCL).pdf); both undated).
- So the leasing note should not use $475 as a Ford lease figure; Ford's lease disposition fee is unpublished.

#### L6. GM Financial disposition fee cap: $495 (snippet) versus Chevrolet up to $395 (CarWhere)

Status: settled for Chevrolet 2025.

- GM Financial's 2025 Chevrolet lease-end guide: "If you buy or lease a new GM vehicle, your disposition fee of up to $395 may be waived", and "As stated in your contract, you may be charged a disposition fee of up to $395" ([GM Financial 2025 Chevrolet lease-end guide PDF](https://gmfinancial.com/content/dam/gmf/eol/pdf/2025/Chevy-Digital-LE-Guide-2025.pdf), PDF created 2025-02-03, copyright 2025).
- The 2026 GMC guide gives no amount: "you may be charged a disposition fee if your state allows" ([GM Financial 2026 GMC lease-end guide PDF](https://mylease.gmfinancial.com/content/dam/gmf/documents/en/2026/lease-end-guide-gmc-2026-v2.pdf), copyright 2025).
- The $495 snippet was not found in either guide; no GM source for it was opened.
  The 2026 Chevrolet guide was not looked for; if it exists, it would show whether the cap changed for 2026.

#### L7. Edmunds and Cox average loan APRs (7.0% Edmunds Q3 2026; 9.23% Cox, apparently August 2025)

Status: partly settled (Cox figure contradicted; Edmunds still snippet only).

- Cox Automotive's August 2025 Dealertrack report gives the average contract rate falling "from 10.87% to 10.69%" (July to August 2025, all loans) ([Cox Automotive, August 2025 Dealertrack Credit Availability Index](https://www.coxautoinc.com/insights/august-2025-dealertrack-cai/), 2025-09-10).
  So 9.23% is not Cox's all-loans August 2025 rate; where it came from is unknown.
- Edmunds 7.0% for Q3 2026 appears again in a search summary (see F8; snippet only, not opened).
  This item is financing territory and does not change the leasing note's findings.

#### L8. What Experian's "Leasing rates decrease" bullet means

Status: still open (blocked).

- The Experian Q1 2026 PDF returned 403 today, so the slide images could not be viewed.
  Check that would settle it: Amelia opens the PDF and reads slides 20 to 27.

#### L9. Dealers can mark up the money factor above the captive's buy rate

Status: still open (loan markup confirmed; lease markup not found in a primary source).

- The loan mechanism is confirmed (see F10).
- No CFPB, FTC or Federal Reserve page opened describes money factor markup on leases.
  The CFPB's 2019 examination procedures cover leases as a product but use "buy rate" only for retail installment contracts.
  Searched: ""money factor" dealer markup "buy rate" lease FTC OR CFPB OR federalreserve.gov"; the results were 2012 FTC roundtable comments and advocacy pieces about loan markup, not opened.
- Snippet only, not opened: a Honda dealer disclaimer said "dealer participation may affect actual payment", which suggests dealer pricing room in captive lease offers but does not say whether it is in the money factor.
  Check that would settle it: an FTC or state attorney general source on lease rate participation, or a captive lender's dealer agreement.

#### L10. The federal EV lease credit ended for vehicles acquired after 2025-09-30

Status: settled.

- IRS: "Update: The Qualified Commercial Clean Vehicle Credit is not available for vehicles acquired after Sept. 30, 2025." ([IRS, Commercial Clean Vehicle Credit](https://www.irs.gov/credits-deductions/commercial-clean-vehicle-credit), page last reviewed 2026-07-13).
- IRS: "Update: The New Clean Vehicle Credit is not available for vehicles acquired after Sept. 30, 2025." ([IRS, Credits for new clean vehicles purchased in 2023 or after](https://www.irs.gov/credits-deductions/credits-for-new-clean-vehicles-purchased-in-2023-or-after), page last reviewed 2026-07-13).
- How leases got the credit: IRS FAQ Q5 asks "Is a taxpayer that leases clean vehicles to customers as its business eligible to claim the Qualified Commercial Clean Vehicle Credit?" and answers that it "depends on who is the owner of the vehicle for federal income tax purposes", decided by whether "the lease is respected as a lease or recharacterized as a sale" ([IRS, Topic G FAQs, Qualified Commercial Clean Vehicle Credit](https://irs.gov/newsroom/topic-g-frequently-asked-questions-about-qualified-commercial-clean-vehicle-credit), page last reviewed 2026-07-28).
- So the lessor-claimed 45W route that leases used ends with 45W itself, for vehicles acquired after 2025-09-30.
  "Leasing loophole" is an informal name, not the IRS's; whether a given lessor passed the credit through to the payment was always the lessor's choice (inference; not stated by the IRS).
- This also confirms the README's statement on the federal Clean Vehicle Credit; note the IRS wording is "acquired after", not "purchased after".

(Integrating session, 2026-12-02: the PDF says "disposal fee of $475", not "disposition fee"; corrected above.)

## Corrections to existing notes

1. `research/2026-12-01-financing.md`, line 141.
   Old: "a lender sheet like Cobalt's rises about 1.75 points from the 2022-2021 band to the 2020-2018 band at similar terms".
   New: "a lender sheet like Cobalt's rises 0.4 to 1.25 points from the 2022-2021 band to the 2020-2018 band at similar terms (1.75 points from the 2024-2023 band)".
   Source: [Cobalt auto loan rates](https://cobaltcu.com/bank/loans/rates/auto-loan-rates), effective 2026-12-02 (the note's quoted rates are unchanged from 2026-11-25); arithmetic in `scripts/arith.py`.
2. `research/2026-12-01-financing.md`, line 115.
   Old: "Cobalt offers 73-84 months only on loans over $25,000".
   New: "Cobalt marks its 73-84 month rows with a footnote reading '79 - 84 months financing available on loans exceeding $25,000 only' (the page does not say whether 73-78 months needs $25,000)".
   Source: same page, footnote "**".
3. `research/2026-12-01-financing.md`, line 57.
   Old: "Other credit unions' definitions appeared in search results (Visions FCU: current model year or previous two calendar years up to 25,000 miles; OUCU: current or prior model year under 15,000 miles; Allegacy: under 5,000 miles): snippet only, not opened."
   New: "OUCU: current or prior model year with fewer than 15,000 miles; Allegacy: fewer than 5,000 miles and the current, previous or upcoming model year ('typically'); Visions FCU: its FAQ says current model year, or previous two calendar years with no more than 25,000 miles, but its December 2026 rate sheet says 'Current and Previous 3 Calendar Year Vehicles' with no mileage cap (the two conflict)."
   Sources: the OUCU, Allegacy and two Visions pages under F9.
4. `research/2026-12-01-financing.md`, line 101.
   Old: "A secondary aggregator (Auto Dealer Today, via search snippet) attributed "6.6%" new and "11.4%" used to Experian for a later quarter".
   New: add "these match Experian's Q3 2025 averages (6.56% new, 11.40% used) as given in a 2026-12-02 search snippet, so the quarter is probably earlier, not later; snippet only, not opened".
   Source: search snippet only (see F7); offered as a likely explanation, not a confirmed correction.

Resolutions of the leasing note's "Unverified" items that change what the note can use (the note itself makes no wrong claim, since the items were labelled unverified):

- Leasing line 141 (Ford $475): the $475 is a Ford Options balloon-contract fee; Ford's lease disposition fee is unpublished (L5).
- Leasing line 143 (GM $495 versus $395): GM Financial's 2025 Chevrolet guide says "up to $395" (L6).
- Leasing line 145 (Cox 9.23%): Cox's August 2025 all-loans average contract rate was 10.69% (L7).
- Leasing line 150 (EV lease credit): confirmed by IRS pages (L10).
- Leasing line 139 (Hyundai $400 disposition fee): confirmed from a 2018 HMF document (L4).

## Still unverified

Each with the check that would settle it.

- F1: whether any lender gives CPO cars a better rate than ordinary used; check Columbia Credit Union's rate sheet in a browser.
- F2: that finance-company used-car borrowers are riskier than bank borrowers (borrower credit mix); check an Experian lender-type by tier breakdown.
- F3: whether the NCUA/S&P rates are best-tier ("as low as") rates; check S&P RateWatch documentation or ask NCUA.
- F5: where the Cobalt 6.09% and 6.29% snippet came from; not checkable without an archive; suggest dropping it.
- F6: whether Experian's Q2 2026 and Q1 2026 lender shares measure the same thing; check the Q2 2026 report's slide (behind a form).
- F7: Experian's Q3 2026 averages, and whether the 6.6% / 11.4% snippet is Q3 2025; check Experian's Q3 2025 PDF and, when posted, Q3 2026.
- F8: Edmunds' own Q2 and Q3 2026 figures; check Edmunds' press releases in a browser.
- F10: typical size of dealer rate markup; check CRS IF11192 or the CFPB consent orders.
- L1: J.D. Power's "projected wholesale value" wording; check the ALG award information page in a browser.
- L2: LeaseGuide's 45% to 60% range; find the article's current URL.
- L3: captive acquisition fees (Honda $595, Hyundai $650, the $595 to $1,195 range); check manufacturer offer disclaimers.
- L4: Honda and Hyundai overage rates, Hyundai's $300 purchase option fee, RAV4 at 10,000 miles; check the same disclaimers.
- L4: whether HMF's $400 disposition fee (2018 document) is still current; check a current HMF lease agreement or hmfusa.com.
- L6: whether GM's 2026 Chevrolet guide keeps the $395 cap; look for that guide.
- L7: the source of Cox's "9.23%"; probably a different Cox series or period.
- L8: the meaning of Experian's "Leasing rates decrease"; view slides 20 to 27 of the Q1 2026 PDF.
- L9: dealer markup of lease money factors; check an FTC or state attorney general source.
- Unchecked inference in F10: that no federal rule now caps dealer markup; I found none after Public Law 115-172 but did not search further or look at state law.

## Blocked or unread

All on 2026-12-02; none retried with another tool, user agent, archive or cache.

- https://www.experian.com/content/dam/noindex/na/us/automotive/finance-trends/2026/experian-2026-q1-2026-safm.pdf: HTTP 403 to curl.
  Needed for F6 and L8 (slide images); the research agent read it yesterday.
  Because of this refusal I fetched nothing else from experian.com (F7, F2).
- https://www.columbiacu.org/wp-content/uploads/Vehicle-Loans_09.15.2025.pdf: HTTP 429.
  Would show whether Columbia Credit Union discounts CPO loans (F1).
- https://www.oregonstatecu.com/loans/auto-loans-product-disclosure-page: HTTP 403 (F1).
- https://elevationscu.com/rates/auto: HTTP 403 (F1).
- https://visionsfcu.org/articles/education/auto-loans: HTTP 403; a search summary said it treats the newest four model years as new regardless of mileage (F9).
- https://lib.msu.edu/data/RateWatchScholar: HTTP 200 with an empty bot-wall page (an Incapsula script, no content); treated as a block (F3).
- https://crsreports.congress.gov/product/pdf/IF/IF11192: HTTP 403; would give dealer markup background and possibly size (F10).
- https://automobiles.honda.com/tools/current-offers: HTTP 403; would give Honda acquisition fees and overage rates (L3, L4).
- https://www.teamhonda.com/offerdetails-New-Baton-Rouge-Louisiana-399MO-LEASE-ON-NEW-2026-RIDGELINE-RTL-1837626: HTTP 404 (offer expired, not a refusal).
- Not attempted because the site refused the research agent on 2026-12-01: jdpower.com (L1), edmunds.com (F8), toyota.com (L4), navyfederal.org rate page.

## Deferred and open questions

- Whether the leasing note's fee defaults should change: drop $475 as a Ford figure, keep $395 (Stellantis, now also GM Chevrolet 2025) as the default disposition fee, and add $400 (Hyundai, 2018 document). Amelia decides, through the integrating session.
- Whether to model dealer rate markup (README open thread "Whether to model a dealer marking up the loan rate above the lender's rate"): the mechanism is now sourced from the CFPB, but no typical size is; Amelia decides whether to add it as a hand-entered spread with no default.
- Whether CPO stays "used for rate purposes" by default, given that one credit union may give a 0.25% CPO discount (unconfirmed): Amelia decides; no change suggested unless Columbia's sheet confirms it.
- Whether the Cobalt rate sheet stays as the used-car age surcharge example, given its own loan example is arithmetically wrong and its row labels overlap: Amelia decides (the README thread "Whether to add a used-car age surcharge").
- Visions FCU's conflicting definitions of new: no action suggested beyond reporting; it reinforces the README thread on whether the app classifies new-rate eligibility by rule or asks the user (Amelia).
- Left out deliberately: I did not search state law on dealer markup caps (outside the financing note's questions); whether that matters is Amelia's call.

## For other parts

- Part E (fixtures): do not use Cobalt's published loan example ($30,000, 48 months, 9.89%, $823.60) as a test case; the formula gives $759.29, so the page is wrong (see F4 and `scripts/arith.py`).
- Part B (Nebraska): GM Financial's 2025 and 2026 guides say "Some states charge sales tax on the disposition fee when it is paid" and that "some localities have property taxes (often called ad valorem tax) that apply to automobiles, purchased and leased"; worth checking whether Nebraska taxes the disposition fee and who pays the motor vehicle tax on a leased car.
- Part C (depreciation): the CFPB calls the residual "the projected market value of the vehicle at the end of the lease", while J.D. Power (snippet only) calls it a "projected wholesale value"; this bears on comparing residuals with the depreciation curve.
- Part F (platform): nothing new.

## Sources

All accessed 2026-12-02 by raw download (curl), except where marked as search snippets.

- [Federal Reserve G.20 Finance Companies, release date 2026-11-16](https://www.federalreserve.gov/releases/g20/current/default.htm)
- [NCUA, credit union and bank rates 2025 Q4](https://ncua.gov/analysis/cuso-economic-data/credit-union-bank-rates/credit-union-and-bank-rates-2025-q4)
- [UC Irvine Libraries, RateWatch Scholar historical data, About (secondary, last updated 2026-09-11)](https://guides.lib.uci.edu/ratewatch-scholar-historical-data/about-access)
- [Cobalt Credit Union auto loan rates (effective 2026-12-02)](https://cobaltcu.com/bank/loans/rates/auto-loan-rates)
- [Metro Credit Union vehicle loan rates (accurate as of 2026-03-11)](https://metrocu.org/vehicle-loan-rates)
- [Visions FCU FAQ, new vehicle qualification](https://visionsfcu.org/faq/loans/new-vehicle-qualification)
- [Visions FCU auto rates (effective 2026-12-01 to 2026-12-31)](https://visionsfcu.org/auto-rates)
- [OUCU new auto loans](https://oucu.org/borrow/vehicle-loans/auto-loans/new-auto-loans)
- [Allegacy new vehicle loans](https://allegacy.org/personal/vehicle-loans/new)
- [CFPB auto finance factsheet, March 2013 (PDF)](https://files.consumerfinance.gov/f/201303_cfpb_march_Auto-Finance-Factsheet.pdf)
- [CFPB automobile finance examination procedures, August 2019 (PDF)](https://files.consumerfinance.gov/f/documents/201908_cfpb_automobile-finance-examination-procedures.pdf)
- [Public Law 115-172, 2018-05-21 (govinfo PDF)](https://www.govinfo.gov/content/pkg/PLAW-115publ172/pdf/PLAW-115publ172.pdf)
- [IRS, Commercial Clean Vehicle Credit (last reviewed 2026-07-13)](https://www.irs.gov/credits-deductions/commercial-clean-vehicle-credit)
- [IRS, Credits for new clean vehicles purchased in 2023 or after (last reviewed 2026-07-13)](https://www.irs.gov/credits-deductions/credits-for-new-clean-vehicles-purchased-in-2023-or-after)
- [IRS, Topic G FAQs on the Qualified Commercial Clean Vehicle Credit (last reviewed 2026-07-28)](https://irs.gov/newsroom/topic-g-frequently-asked-questions-about-qualified-commercial-clean-vehicle-credit)
- [GM Financial 2025 Chevrolet lease-end guide (PDF, created 2025-02-03)](https://gmfinancial.com/content/dam/gmf/eol/pdf/2025/Chevy-Digital-LE-Guide-2025.pdf)
- [GM Financial 2026 GMC lease-end guide (PDF, copyright 2025)](https://mylease.gmfinancial.com/content/dam/gmf/documents/en/2026/lease-end-guide-gmc-2026-v2.pdf)
- [Hyundai Motor Finance Lease-End Kit (PDF on a dealer's server, created 2018-07-27)](https://pictures.dealer.com/sheehyhyundaiofwaldorf/a8438de60a0e0ca3664f2f8fa4ed6a09.pdf)
- [Hyundai Motor Finance lease-end guide (PDF on a dealer's server, created 2015-01-10)](https://pictures.dealer.com/midislandhyndai/c57fc5980a0e0acc61dd701f41818eba.pdf)
- [Ford Credit, Ford Options](https://www.ford.com/finance/finance-options/ford-options)
- [Ford Options Renewal Guide (PDF)](https://www.ford.com/finance/content/dam/ford64/us/pdf/lease-end/FordOptions_RenewalGuide.pdf)
- [Ford Credit Lease Renewal Guide (PDF)](https://www.ford.com/finance/content/dam/ucl/brandsites/pdf/FordCredit_LeaseRenewalGuide_US.pdf)
- [Ford commercial Red Carpet Lease renewal guide (PDF)](https://www.ford.com/finance/content/dam/ford64/us/pdf/commercial/retail-financing/LRG%20-%20U.S.%20Commercial%20Red%20Carpet%20Lease%20(RCL).pdf)
- [Cox Automotive, August 2025 Dealertrack Credit Availability Index (2025-09-10)](https://www.coxautoinc.com/insights/august-2025-dealertrack-cai/)
- [LeaseGuide, ?p=8713 (now redirects to the home page)](https://www.leaseguide.com/?p=8713)
- Search snippets only, not opened (2026-12-02): Columbia Credit Union CPO discount; Experian Q3 2025 averages (6.56%, 11.40%); Edmunds Q3 2026 figures; J.D. Power ALG residual definition; LeaseGuide 45% to 60%; Honda dealer disclaimers ($595 acquisition fee, $0.15 or $0.20 per mile by MSRP, "dealer participation"); Visions FCU education article.
