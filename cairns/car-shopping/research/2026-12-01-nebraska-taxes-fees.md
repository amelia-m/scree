# Research: Nebraska taxes and fees on vehicle purchases and leases

> **Follow-up, 2026-12-02:** a verification pass settled some of this note's "Unverified" items and lists corrections to it in [2026-12-02-verify-nebraska.md](2026-12-02-verify-nebraska.md), under "Corrections to existing notes".
> Those corrections were folded into the text below on 2026-12-04, each marked "corrected 2026-12-02" or "Follow-up 2026-12-02"; the verify file keeps the full evidence (R1 to R14).

Topic 3 of the car shopping cost comparer background research (task contract v1.0, 2026-12-01).
Researched 2026-12-01 by a Claude Code research agent (Claude Opus 5.5) with WebSearch, WebFetch and, for PDFs and one zip file that WebFetch could not read, a plain download followed by `pdftotext` or `unzip`.
All sources were accessed 2026-12-01.

## Summary

Nebraska charges a 5.5% state sales tax on vehicle purchases plus the local rate of the city where the vehicle is registered; as of the 4th quarter 2026 rate file, local city rates run from 0.5% to 2.0%, with Omaha at 1.5% (7.0% total) and Lincoln at 1.75% (7.25% total).
The taxable amount is the sales price minus the trade-in allowance and minus a manufacturer rebate assigned to the dealer at the time of sale; a rebate received after the sale does not reduce it, and document processing charges, dealer prep, destination and service contracts are included in the taxable price.
Private-party sales are taxed at the same rates as dealer sales: the buyer pays the tax to the county treasurer at registration, within 30 days of purchase.
An operating lease is taxed on each monthly payment (and on any down payment, deposit or initial payment) at the state rate plus the local rate of the lessee's address, and a buyout at lease end is taxed as a sale; a returned leased car never earns a trade-in allowance.
Every year the owner pays a motor vehicle tax set by statute from the car's MSRP when new (for example $580 for a $34,000 to $35,999 MSRP) times an age factor that falls from 1.00 in the first year to 0.00 from the 14th year on.
On top of that come a motor vehicle fee of $5, $20 or $30 by MSRP band (the $20 and $30 bands scaled 1.00, 0.70, 0.35 with age; the $5 band is not scaled), a $15 registration fee, $5.50 in per-registration fund fees, a $4.10 plate fee whenever plates are issued, and a $10 title fee at purchase.
Battery-electric and hydrogen passenger vehicles pay an extra $150 a year and plug-in hybrids $75 a year (current statute; the amounts came with LB1317, 2024, inferred from the statute history, see section 7); ordinary hybrids pay nothing extra in the sources read.
Some cities add a wheel tax: Lincoln's own page gives $74 a year; Omaha's figure was not found in a primary source.
No Nebraska cap on dealer documentation fees was found; a crowd-sourced site gives an average of $220 for 2026, against $329 in a search snippet, so the app should take it as an input.

## Findings

### 1. State and local sales tax on vehicle purchases

- The state rate is 5.5%, and "local sales tax can vary up to 2.5% more", per the Nebraska DMV's [2025 Motor Vehicle Taxes](https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf) summary (data year 2025; PDF text read after download).
- The Department of Revenue's [Local Sales and Use Tax Rates, effective July 1, 2026](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_07-01-2026.pdf) lists, among others (local rate, then state plus local):
  - Omaha 1.5%, 7.0%.
  - Lincoln 1.75%, 7.25%.
  - Bellevue 1.5%, 7.0%.
  - Grand Island 2.0%, 7.5%.
  - Kearney 1.5%, 7.0%.
  - Dakota County 0.5% (6.0% total), added "only ... when the location is outside of a municipality that imposes a local sales and use tax rate".
- The 4th quarter 2026 rate data file, [NETaxData_2026Q4.zip](https://revenue.nebraska.gov/sites/default/files/doc/NETaxData_2026Q4.zip) (file dated 2026-09-09, listed on the Department's [rates and boundary files page](https://revenue.nebraska.gov/businesses/sales-and-use-tax-rates-and-boundary-files-downloading)), gives the same rates for those five cities, with end date 2999-12-31.
  Counting the rows still in effect in that file: 3 places at 0.5%, 87 at 1.0%, 140 at 1.5%, 1 at 1.75% (Lincoln), 39 at 2.0%; none above 2.0%.
  The only changes effective in 2026 in that file are four small places (FIPS 16830, 15360, 52960, 14450; the last is Edgar, raised to 1.5% from July 1, 2026 per the July table).
- Which local rate applies: "Motor vehicles registered at an address within the boundaries of a taxing jurisdiction that imposes a local tax, are subject to local tax" ([Form 6 instructions, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf), line 6).
  So the rate follows the buyer's registration address, not the dealer's location.
- What is in the taxable price ([Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf), line 1): dealer-installed options and their labor, GAP waiver contracts, buyer's fees, dealer preparation, service and maintenance agreements, warranty transfers, destination charges, "Document processing charges", the federal gas guzzler tax, and the value of the federal Clean Vehicle Credit a dealer received.
  Not in it: title and lien fees paid by the dealer to public officials, loan payoffs, dealer discounts, and manufacturer rebates issued to the purchaser at the time of sale.
- Rebates: a manufacturer's rebate assigned to the dealer at the time of sale is subtracted (Form 6 line 3); "A rebate received by the purchaser from a manufacturer after the sale does not reduce the sales and use tax base" ([316 NAC 1-020.08](https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-020), regulation dated November 11, 1998 on the page, not labelled as the effective date).
- Federal Clean Vehicle Credit: Form 6 says it "is not a rebate", must be included in the sales price, and "was only available on an EV or FCV that was purchased by September 30, 2025" ([Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf)).
- Tire fee: $1 per new tire, including the spare, on new vehicles and on new tires on a used vehicle sold by a dealer; individuals selling used vehicles do not report it ([Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf), line 10).
- Out-of-state purchases: tax properly paid to another state is credited against Nebraska state plus local tax at first Nebraska registration, with no refund if the other state's tax is higher (Form 6 line 8; also [316 NAC 1-020.04](https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-020)).
- Deadline: tax is paid to the county treasurer, DMV or designated county official within 30 days of purchase; penalty and interest after that (Form 6 instructions; the [DMV Vehicle Registration page](https://dmv.nebraska.gov/node/435), undated, says "Newly purchased vehicles must be registered, and sales tax paid, within 30 days of the date of purchase").

### 2. Trade-in treatment

- The tax base is the total sales price minus "the total of any trade-in allowance for another motor vehicle" and rebates used to reduce the price ([316 NAC 1-020.03A](https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-020)); Form 6 line 4 is line 1 minus lines 2 and 3, and "If zero or less, enter zero" with no refund for a negative base ([Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf)).
- The trade-in must be titled in the purchaser's name and taken in trade at the time of the sale; a motorboat, ATV or UTV traded in also counts (Form 6 line 2).
- A leased vehicle returned to the lessor earns no trade-in allowance, even if the dealer buys it out ([Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf) line 2; [Nebraska Sales Tax on Leased Motor Vehicles, June 2014](https://revenue.nebraska.gov/files/doc/info/6-373.pdf), page 3).

### 3. Private-party versus dealer sales

- Private-party sales are taxable at the same state and local rates.
  The occasional-sale exemption excludes "Any sale of a motor vehicle or motorboat, except a sale described in Reg-1-022.02 or Reg-1-022.03", which cover intercompany transfers and business reorganizations only ([316 NAC 1-022](https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-022)).
- An individual seller without a sales tax permit must complete Form 6 for every vehicle sale and give the buyer two signed copies; the buyer pays the tax at registration ([Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf), "Individual Without a Sales Tax Permit").
- The DMV's [Transfer of Ownership page](https://dmv.nebraska.gov/node/465) (undated, footer 2026) says the seller provides "a Bill of Sale or a completed Nebraska Department of Revenue Form 6", the buyer must obtain a title "within 30 days of the date of purchase", with the "$10.00 titling fee".
- Differences for the model: a private seller charges no document fee and no dealer fees, and reports no tire fee; a trade-in allowance also applies between individuals: "When a motor vehicle is traded between individuals, the only valid trade-in allowance that may be used as a deduction when computing the tax base is that given for another motor vehicle, motorboat, or ATV/UTV", and the trade "must occur at the time of the sale" ([Instructions for County Treasurers, Rev. November 2021](https://revenue.nebraska.gov/sites/revenue.nebraska.gov/files/doc/info/6-191.pdf), page 7) (corrected 2026-12-02, [verify file](2026-12-02-verify-nebraska.md); the note had inferred dealer sales only).
- Gifts and inheritances are exempt where the donor paid tax on the previous transfer (Form 6 exemption 10).

### 4. How leases are taxed

From the Department of Revenue information guide [Nebraska Sales Tax on Leased Motor Vehicles](https://revenue.nebraska.gov/files/doc/info/6-373.pdf) (Rev. 6-2014, dated June 10, 2014; "binding on the Nebraska Department of Revenue (Department) until amended"):

- "The gross receipts from the lease or rental of motor vehicles in this state are subject to Nebraska and any applicable local sales tax."
- Tax applies to "the total amount of the lease or rental", which "includes any deposits, down payments, initial payments, services, and any other taxable charges"; "Amounts paid by the lessee for in lieu of property taxes are not taxable."
- Long-term leases: tax is collected "on the total amount of each periodic payment at the rate in effect at the primary property location", the lessee's address, for the whole lease.
  So the tax is paid monthly with each payment, not up front on the vehicle's price.
- The guide covers operating leases; a capital or financing lease is "taxed on the total contract price at the beginning of the lease".
- Lessor's option: a lessor may, with Department approval on Form 15, pay sales tax on the vehicle's cost instead of on lease receipts, for vehicles leased for one year or more; then no tax is charged on the payments (also [316 NAC 1-019.07](https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-019)).
  A lessee cannot tell from the rules which method a given lessor uses.
- Buyout: "When a lessee exercises a buy-out option ... sales tax on the buy-out amount must be paid to the county treasurer at the time of registration or within 30 days of the purchase".
- The regulation ([316 NAC 1-019.04](https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-019)) adds that the leased amount "includes any services which are a part of the lease and any amount for which credit is given to the lessee".
- The registration fee for leased passenger vehicles is the same $15 as for owned ones ([DMV Registration Fees and Taxes](https://dmv.nebraska.gov/node/514)), and the [DMV Vehicle Registration page](https://dmv.nebraska.gov/node/435) asks for the signed lease agreement when registering a leased vehicle.
  Who pays the yearly motor vehicle tax on a leased car: the lessee, at the county treasurer, with the registration (DMV Registration Manual page 2-16, "Leased Vehicles"; 60-395 gives the refund to "the registered owner or lessee"); so the app models it as paid by the lessee, not taxed as part of the lease payment (Follow-up 2026-12-02, [verify file](2026-12-02-verify-nebraska.md), R4).

### 5. Yearly motor vehicle tax (by value and age)

- The tax "is assessed on a vehicle at the time of initial registration and annually thereafter until the vehicle reaches 14 years of age or more", based on the MSRP, which "is set by the manufacturer and can never be changed" ([DMV 2025 Motor Vehicle Taxes](https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf)).
- Tax = base tax times the age fraction ([Neb. Rev. Stat. 60-3,187](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187), last amended Laws 2019, LB270).
- Base tax for automobiles by "Value when new" (60-3,187(3)(a)): up to $3,999, $25; $4,000 to $5,999, $35; $6,000 to $7,999, $45; $8,000 to $9,999, $60; $10,000 to $11,999, $100; then $40 more for each further $2,000 band ($12,000 to $13,999, $140; $20,000 to $21,999, $300; $30,000 to $31,999, $500; $40,000 to $41,999, $700; $50,000 to $51,999, $900; $60,000 to $61,999, $1,100; $98,000 to $99,999, $1,860); $100,000 and over, $1,900.
  The full 50-row table is in the statute; the $40 step was checked against every row returned.
- Age fractions (60-3,187(2)): year 1, 1.00; 2, 0.90; 3, 0.80; 4, 0.70; 5, 0.60; 6, 0.51; 7, 0.42; 8, 0.33; 9, 0.24; 10 and 11, 0.15; 12 and 13, 0.07; 14 and older, 0.00.
- Age is by model year: "Current model year vehicles are designated as first-year motor vehicles for purposes of the schedules" (60-3,187(5)); a vehicle newer than the current model year pays the initial (first-year) tax in its first registration period and 95% of it in the second (60-3,187(6)), and the initial motor vehicle fee for six registration periods (60-3,190(9)) (corrected 2026-12-02, [verify file](2026-12-02-verify-nebraska.md), R8).
- A vehicle with a previous salvage brand has the tax "reduced by twenty-five percent" (60-3,187(8)).
- Exemptions include one personal vehicle of a qualifying disabled veteran ([Neb. Rev. Stat. 60-3,185](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C185), last amended Laws 2025, LB650, operative January 1, 2026, which widened "disabled veteran" to the federal definition in 5 U.S.C. 2108 (through 77-202.23), so more veterans qualify for the one-vehicle exemption from the tax and fee (corrected 2026-12-02, [verify file](2026-12-02-verify-nebraska.md), R10)).
- The DMV's 2025 report says about 1,053,810 of about 2,520,030 registered vehicles were 14 or older and paid $0.00 motor vehicle tax ([DMV 2025 Motor Vehicle Taxes](https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf)).
- No proration for partial years appears in [60-3,186](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C186); there is no proration on purchase either: a new 12-month registration period starts at registration (60-3,184(5)), and the seller, not the buyer, gets a refund or trade-in credit for the unexpired whole months (60-395) (Follow-up 2026-12-02, [verify file](2026-12-02-verify-nebraska.md), R8).

### 6. Motor vehicle fee, registration, title, plate and other fees

- Motor vehicle fee ([Neb. Rev. Stat. 60-3,190](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190), last amended Laws 2019, LB156): automobiles with a value when new under $20,000, $5; $20,000 through $39,999, $20; $40,000 or more, $30; the $20 and $30 fees are multiplied by 1.00 in years 1 to 5, 0.70 in years 6 to 10, 0.35 from year 11 on.
  The $5 fee is not scaled: the statute says "Except for automobiles with a value when new of less than $20,000, ... the fee shall be calculated by multiplying the base fee times the fraction" (corrected 2026-12-01 by the integrating session after a raw-text check; the first version applied the factors to all three bands).
  Unlike the motor vehicle tax, it never drops to zero.
- Registration fee: "$15.00 - Registration fee for passenger and leased vehicles" ([DMV Registration Fees and Taxes](https://dmv.nebraska.gov/node/514), undated; same figure in the [DMV 2025 report](https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf)).
- Per-registration fund fees on the same page: $0.50 Emergency Medical System Operation Fund, $2.00 DMV Cash Fund, $1.50 State Recreation Road Fund, $1.50 County General Fund ($5.00 if non-resident).
  These sum to $5.50 (computed here, not stated by the DMV).
- Plate fee: "$4.10 - Plate Fee per plate assessed whenever new, duplicate or replacement plates are issued" ([DMV Registration Fees and Taxes](https://dmv.nebraska.gov/node/514)).
  Plates: two per car through 2028 and one from January 1, 2029 (60-3,100); reissued every six years from 2005, so 2023 and 2029 are issue years (60-3,101) (Follow-up 2026-12-02, [verify file](2026-12-02-verify-nebraska.md), R14).
- Title fee: $10.00 for a county-issued title ([Neb. Rev. Stat. 60-154](https://nebraskalegislature.gov/laws/statutes.php?statute=60-154), last amended Laws 2017, LB263; also the [DMV Transfer of Ownership page](https://dmv.nebraska.gov/node/465)).
- Lien notation: $7 when a loan is recorded on the title ([Neb. Rev. Stat. 60-155](https://nebraskalegislature.gov/laws/statutes.php?statute=60-155), last amended Laws 2017, LB263).
- Wheel tax: "Wheel Tax is charged annually by several cities ranging from $10 to $370" ([DMV 2025 report](https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf)).
  The [City of Lincoln Wheel Tax page](https://lincoln.ne.gov/WheelTax) (undated, footer 2026) says "A car owner pays $74 per year in Wheel Tax."
  Omaha: not found in a primary source (see Unverified).
- Collection: the motor vehicle tax, fee and registration fee are paid to the county treasurer before registration ([60-3,186](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C186)); the DMV points to its Motor Vehicle Tax Estimator on eDmv.Nebraska.gov ([Vehicle Registration page](https://dmv.nebraska.gov/node/435)), which was not opened.

### 7. EV and hybrid fees

- [Neb. Rev. Stat. 60-3,191](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C191) (history: Laws 2011, LB289; Laws 2024, LB1317; Laws 2026, LB207; the fetched page gave July 18, 2026 as the effective date): a yearly fee "in addition to any other fee", of $75 "For a motorcycle or plug-in hybrid electric vehicle", three times the standard fee for commercially registered alternative-fuel vehicles over 7,500 pounds, and "one hundred fifty dollars" for "any other motor vehicle powered by an alternative fuel".
- The [DMV Registration Fees and Taxes page](https://dmv.nebraska.gov/node/514) lists "$150.00 - An alternative fuel fee assessed on electric or hydrogen fuel cell passenger vehicles and trucks", and also "$75.00 - An alternative fuel fee assessed on all electric, hydrogen fuel cell, and plug-in electric motorcycles, and plug-in electric passenger vehicles and trucks", charged at first registration "and again each time the vehicle's registration is renewed" (corrected 2026-12-01 by the integrating session: the first version said the page did not list the plug-in fee; the $75 wording on the DMV page names "plug-in electric passenger vehicles", which reads as plug-in hybrids per the statute).
- The Unicameral Update's [2026 session review, Transportation and Telecommunications](https://update.legislature.ne.gov/?p=41167) (May 15, 2026) says LB207 "passed 49-0", that "The standard registration fee for alternative-fuel vehicles is $150", and that LB207 sets $450 for heavy commercial alternative-fuel vehicles.
  So LB207 did not change the passenger EV or plug-in hybrid amounts; the $150 and $75 amounts came with LB1317 (2024), inferred from the statute history, which lists the session laws but does not say which set which amount (labelled as inference 2026-12-01 by the integrating session).
- Conventional (non-plug-in) hybrids: no fee for them appears in 60-3,191 or on the DMV fee page.

### 8. Documentation fee norms or caps

- No Nebraska statute or regulation capping dealer documentation fees was found.
  Searched: "Nebraska motor vehicle dealer documentation fee cap statute", "Nebraska dealer doc fee average amount no cap Nebraska Motor Vehicle Industry Licensing Board".
- The one cap found is narrower: a dealer taking part in the DMV's electronic dealer services system may charge "a service fee not to exceed fifty dollars" to a purchaser electing to use that system ([Neb. Rev. Stat. 60-1507](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-1507), Laws 2017, LB263; Laws 2018, LB909).
- Document processing charges are part of the taxable sales price ([Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf), line 1).
- Typical amount (secondary source, crowd-sourced dealer quotes): [CarEdge, Car Dealer Doc Fees in Nebraska](https://caredge.com/fees/in/nebraska) shows "Avg Doc Fee, Nebraska" $220, labelled 2026, over 72 dealers, "Based on 128 quotes from the past year".
  A search-result snippet for the same URL gave $329 across 99 dealers "as of August 2026" (snippet only, not what the opened page showed); the two conflict and are both reported.

## Implications for the app

- **Settings table, Nebraska row** (README "Keep them in one settings table"): state rate 0.055; local rate looked up by registration city (finding 1), default to the user's city; an "unincorporated, Dakota County" case at 0.005.
  Ship the city list from the quarterly rate file (finding 1), stamped with its quarter, rather than hand-typed rates.
- **Sales tax formula** (findings 1, 2): `tax = max(0, price + taxable_dealer_fees - trade_in - rebate_at_sale) * (state + local)`.
  Add an input flag for whether a rebate is assigned at sale (reduces the base) or paid later (does not).
  Treat the doc fee, dealer prep, destination and any service contract or GAP rolled into the deal as taxable add-ons; title and lien fees are not taxed.
- **Trade-in** (finding 2): reduce the taxable base only for an owned vehicle traded to the seller; never for a leased car being returned. Show the tax saving of a dealer trade-in as a line, since it is the main reason a dealer trade can beat a private sale.
- **Private-party purchases** (finding 3): same sales tax, no doc fee and no tire fee; a trade-in counts when one vehicle is swapped for another at the time of sale (corrected 2026-12-02; was "no trade-in credit"). The seller-type input from the README changes fees, not the tax rate.
- **Lease tax** (finding 4): tax each monthly payment at state plus local rate, and tax the cap cost reduction or other amount due at signing as well. Add the buyout as a taxable purchase at lease end in the buy-versus-lease comparison. Note in the UI that a lessor using the lessor's option builds the tax into its price instead.
- **Yearly ownership costs** (findings 5, 6, 7): compute for each year `MV tax = base_tax(MSRP band) * age_factor(year)` plus `MV fee = band_fee(MSRP) * fee_factor(year)` (fee_factor is 1 for the $5 band under $20,000 MSRP) plus $15 registration plus $5.50 fund fees plus the city wheel tax plus the alternative fuel fee ($150 EV, $75 plug-in hybrid, $0 otherwise).
  The input is **MSRP when new**, not the price paid, so a used car needs its original MSRP and model year; age counts from model year, with the current model year as year 1.
  Store the two statutory tables (50 base-tax rows, 12 age fractions; 3 fee bands, 3 fee factors) as data with the statute section and the date read.
- **One-time fees** (finding 6): $10 title, $7 lien notation when financed, $4.10 per plate issued, $1 per new tire on dealer sales.
- **Doc fee** (finding 8): an input with a default; the defaults are weak (secondary source, conflicting $220 and $329), so show the source and let the user enter the dealer's actual figure. The README's "dealer fees" line should be taxable by default.
- **Holding-period comparisons**: the motor vehicle tax is front-loaded (a year-1 car pays 1.00 of base, a year-4 car 0.70), which favours nearly new cars in the README's "new versus nearly new" view; the app should show it as its own line rather than inside "taxes and fees".
- **Data feeds**: the only machine-readable source found is the Department of Revenue's quarterly rate zip (CSV by FIPS code); the motor vehicle tax and fee tables are static statute text to be checked yearly. No API was found for the DMV estimator.

## Unverified

- Omaha's wheel tax amount: secondary sites say $50 a year, one calculator says $100 for Douglas County; not opened or confirmed. Check: the City of Omaha or Douglas County Treasurer's own pages, or a call to the treasurer.
  Follow-up 2026-12-02 (R1): still open; the Douglas County Treasurer site returned 403; only a 2019 newspaper report of $50 was opened.
- Whether Lincoln's $74 wheel tax applies the same to every vehicle type, and whether it is current for 2027 renewals: the city page is undated. Check: Lincoln Municipal Code chapter 3.20 or the wheel tax fact sheet.
  Follow-up 2026-12-02 (R2): partly settled; the city page and its 2023 fact sheet both say $74 a year for a car; the per-type schedule (code 3.20.230) loads by JavaScript and was not read.
- Which other cities levy a wheel tax and how much (the DMV gives only the $10 to $370 range). Check: the DMV or each county treasurer; no consolidated list was found.
  Follow-up 2026-12-02 (R3): still open; the DMV's 2025 report still gives only the $10 to $370 range.
- Who pays the yearly motor vehicle tax and fee on a leased car (the lessee directly at registration, or the lessor through the lease payment): inferred, not stated. Check: the DMV County Treasurer's Registration Manual section on leased vehicles, or a call to the DMV at the number on its registration page.
  Follow-up 2026-12-02 (R4): settled; the lessee pays at registration (see finding above).
- Whether a trade-in of an owned car reduces the taxable amount of a new lease in Nebraska: Form 6 line 2 implies a trade-in allowance can apply "on the purchase or lease of another motor vehicle" but no source says how it reduces lease tax. Check: Department of Revenue, 800-742-7474, or the Instructions for County Treasurers Guide named on Form 6.
  Follow-up 2026-12-02 (R5): partly settled; 316 NAC 1-019.04 taxes "any amount for which credit is given to the lessee by the lessor", which points to trade-in equity being taxed like a down payment on a lease (inference; Department confirmation still needed).
- Whether cap cost reductions paid by a manufacturer lease incentive (as opposed to cash from the lessee) are taxable: the guide taxes "down payments, initial payments" but does not mention manufacturer incentives. Check: Department of Revenue.
  Follow-up 2026-12-02 (R6): still open; a Department-only question.
- Whether the lease guide (June 2014) is still current: it says it is binding until amended and no newer version was found. Check: the Department's information guide list.
  Follow-up 2026-12-02 (R7): settled; the Department's guide list still names it ("Leased Motor Vehicles (10/2014)"; the PDF itself says June 2014).
- Whether the motor vehicle tax is prorated for a vehicle registered partway through a registration year, and how a mid-year purchase of a used car interacts with the previous owner's paid registration. Check: the DMV Registration Manual or the eDMV estimator.
  Follow-up 2026-12-02 (R8): settled; no proration on purchase, the seller gets the unexpired months back (see finding above).
- What "Value when new" includes (base MSRP only, or with options and destination): the DMV says MSRP; the statute does not define it on the page read. Check: Nebraska Revised Statute 60-3,184 or the Registration Manual.
  Follow-up 2026-12-02 (R9): settled by 60-3,188(2): MSRP "with standard equipment and not including transportation or delivery cost", so the input is base MSRP for the trim, without options or destination.
- What LB650 (2025) changed in 60-3,185. Check: the LB650 slip law.
  Follow-up 2026-12-02 (R10): settled; see the exemptions finding above.
- Whether vehicles registered inside a Good Life District see any different sales tax rate: the rate file lists districts with a 5.5% state rate (2.75% for one opted-in retailer district), and vehicle sales tax follows the registration address, so this is assumed irrelevant. Check: Department of Revenue.
  Follow-up 2026-12-02 (R11): settled; the state rate is 5.5% everywhere since October 1, 2025, except one class of opted-in "Avenue One" retailers at 2.75%; whether a car dealer could be one was not checked.
- The 2.5% maximum local rate quoted by the DMV versus a highest current city rate of 2.0% in the Q4 2026 file: whether statute allows 2.5% for some cities was not checked. Check: Neb. Rev. Stat. 77-27,142.
  Follow-up 2026-12-02 (R12): settled; cities are capped at 2.0% (Omaha 1.5%); only a 2.0% city plus a county "qualified judgment" tax of 0.5% (77-6403, terminating January 1, 2027) could reach 2.5%, and none is in force.
  The January 1, 2027 rate table is out: Eagle and Hay Springs go to 1.5%, and Winside is new at 1.0%.
- Resolved 2026-12-01 by the integrating session's check: the raw statute page for 60-3,191 reads "Effective Date: July 18, 2026" (the page says effective date, not operative date).
- The number of plates issued for a passenger car and how often they are replaced. Check: the DMV plate pages.
  Follow-up 2026-12-02 (R14): settled; see the plates finding above.

## Blocked or unread

No fetch was blocked (no 403, 429 or login wall).
Not opened, but they matter:

- https://dmv.nebraska.gov/sites/dmv.nebraska.gov/files/doc/dvr/county/RegManual.pdf : the county treasurers' registration manual; likely answers the lease, proration and value-when-new questions above.
- eDmv.Nebraska.gov Motor Vehicle Tax Estimator (exact URL not obtained): the DMV's own calculator, useful to check the app's yearly-cost formula against.
- https://lincoln.ne.gov/files/sharedassets/public/v/6/ltu/transportation/wheel-tax-fact-sheet.pdf : Lincoln wheel tax by vehicle type, marked "Updated 2023" in a search result.
- https://nebraskalegislature.gov/FloorDocs/109/PDF/Slip/LB207.pdf : the 2026 alternative fuel fee bill text.
- https://revenue.nebraska.gov/node/87 : Nebraska Sales and Use Tax FAQs; may cover vehicle and lease questions.
- City of Omaha and Douglas County Treasurer pages on the wheel tax: no URL found by search.
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_10-01-2026.pdf returned 404; the Q4 2026 zip was used instead.

## Deferred and open questions

- How often to refresh the local rate list (quarterly from the Department's zip, or yearly by hand): Amelia decides; affects whether the app ships a data file or a build step.
- Whether the app models lessor's-option leases (tax built into the price) or always assumes tax on each payment: Amelia decides; the second is the default the guide describes.
- Whether to include wheel taxes beyond Lincoln (and Omaha once confirmed), or leave the wheel tax as a user input with a city default: Amelia decides.
- Whether to model the motor vehicle tax for a vehicle registered in another state first (credit for tax paid elsewhere): left out as out of scope for a Nebraska buyer; Amelia decides if it matters.
- Leased-vehicle trade-in and incentive treatment (two Unverified items above) need a call or email to the Department of Revenue; sending it is Amelia's call.
- The Federal Clean Vehicle Credit ended for purchases after September 30, 2025 (finding 1); whether the README's "EV tax credits where they apply" line stays: Amelia or topic 5.
- Disabled-veteran and salvage-brand reductions to the motor vehicle tax are noted but not proposed as inputs: Amelia decides.

## For other topics

- Topic 2 (leasing): in Nebraska the down payment and other amounts due at signing are taxed along with each monthly payment, and a returned lease car gets no trade-in credit ([lease guide, June 2014](https://revenue.nebraska.gov/files/doc/info/6-373.pdf)).
- Topic 2 (leasing): the buyout at lease end is taxed as a purchase in Nebraska (same guide).
- Topic 5 (running costs): Nebraska's yearly $150 EV and $75 plug-in hybrid fees are a running cost for those powertrains ([60-3,191](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C191)).
- Topic 5 or Amelia: Form 6 (Rev. 9-2025) says the federal Clean Vehicle Credit applied only to EVs purchased by September 30, 2025.
- Topic 4 (depreciation): Nebraska registers about 1.05 million of 2.52 million vehicles as 14 or more years old (DMV 2025 report), a hint of long ownership periods in the state.

## Sources

All accessed 2026-12-01.

- https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf : Nebraska DMV, 2025 Motor Vehicle Taxes (data year 2025); downloaded and read with pdftotext.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187 : Neb. Rev. Stat. 60-3,187, motor vehicle tax schedules.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190 : Neb. Rev. Stat. 60-3,190, motor vehicle fee.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C191 : Neb. Rev. Stat. 60-3,191, alternative fuel fee.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C186 : Neb. Rev. Stat. 60-3,186.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C185 : Neb. Rev. Stat. 60-3,185, scope and exemptions.
- https://nebraskalegislature.gov/laws/statutes.php?statute=60-154 : Neb. Rev. Stat. 60-154, title fees.
- https://nebraskalegislature.gov/laws/statutes.php?statute=60-155 : Neb. Rev. Stat. 60-155, lien notation fees.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-1507 : Neb. Rev. Stat. 60-1507, electronic dealer services fee.
- https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-020 : 316 NAC 1-020, motor vehicles (sales and use tax).
- https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-019 : 316 NAC 1-019, rental or lease of vehicles.
- https://law.cornell.edu/regulations/nebraska/316-Neb-Admin-Code-ch-1-SS-022 : 316 NAC 1-022, occasional sales.
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf : Form 6 and instructions, Rev. 9-2025; downloaded and read with pdftotext.
- https://revenue.nebraska.gov/files/doc/info/6-373.pdf : Nebraska Sales Tax on Leased Motor Vehicles, information guide, June 2014; downloaded and read with pdftotext.
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_07-01-2026.pdf : Local Sales and Use Tax Rates effective July 1, 2026; downloaded and read with pdftotext.
- https://revenue.nebraska.gov/businesses/sales-and-use-tax-rates-and-boundary-files-downloading : rate and boundary file listing.
- https://revenue.nebraska.gov/sites/default/files/doc/NETaxData_2026Q4.zip : 4th quarter 2026 rate data (file dated 2026-09-09); downloaded and the rates CSV read.
- https://dmv.nebraska.gov/node/514 : DMV, Registration Fees and Taxes (undated).
- https://dmv.nebraska.gov/node/435 : DMV, Vehicle Registration (undated).
- https://dmv.nebraska.gov/node/465 : DMV, Transfer of Ownership (undated).
- https://update.legislature.ne.gov/?p=41167 : Unicameral Update, Session Review 2026: Transportation and Telecommunications, May 15, 2026.
- https://lincoln.ne.gov/WheelTax : City of Lincoln, Wheel Tax (undated).
- https://nebraskalegislature.gov/app_rev/source/motorvehicle_taxesfees.htm : Nebraska Legislature, Motor Vehicle Taxes and Fees (undated, data about 2007); background only, no figures used.
- https://caredge.com/fees/in/nebraska : CarEdge, Car Dealer Doc Fees in Nebraska (secondary, labelled 2026).
