# Verify: Nebraska taxes and fees (part B)

Follow-up to `cairns/car-shopping/research/2026-12-01-nebraska-taxes-fees.md`, under task contract v1.0 of 2026-12-02 (part B).
Researched 2026-12-02 by a Claude Code agent (Claude Opus 5.5) with curl, pdftotext and python3 on raw downloads, plus WebSearch for finding pages.
Every quotation below was read from raw text (statute HTML, PDFs turned to text with `pdftotext -layout`), not from a WebFetch summary.
All sources were accessed 2026-12-02.
Downloads are in `_scratch/followups/verify-nebraska-downloads/`; the small helper scripts are in `_scratch/followups/verify-nebraska-scripts/`.
The downloads and scripts named here stayed in the session's scratch folder and were not committed, so they are not in this repository.
No API was called, no form was submitted, and nobody was contacted.

## Summary

Of the 13 items in the note's "Unverified" list (one of which the integrating session had already resolved on 2026-12-01), 8 are now settled from primary sources, 2 are partly settled, and 3 stay open.

- **Settled:** what "value when new" includes (MSRP with standard equipment, excluding transportation or delivery, 60-3,188(2)); proration (none on purchase: a new 12-month registration period starts at registration, and the seller gets a refund or credit for unexpired months, 60-3,184(5) and 60-395); who pays the motor vehicle tax on a leased car (the lessee registers and pays at the county treasurer); what LB650 (2025) changed (it widened the definition of "disabled veteran" behind the 60-3,185 exemption, operative January 1, 2026); the 2.5% local figure (cities are capped at 2.0%, Omaha at 1.5%, and only a county "qualified judgment" tax of 0.5% on top of a 2.0% city could reach 2.5%; none is in force); whether the 2014 lease guide is current (yes, it is still the Department's listed guide); Good Life Districts (the state rate is 5.5% everywhere since October 1, 2025 except for one class of opted-in retailers); plates (two per car through 2028, one from 2029; reissued every six years).
- **Partly settled:** Lincoln's wheel tax (the city's 2023 fact sheet and current page both say $74 for a car; the per-vehicle-type schedule in the city code could not be read); a trade-in toward a lease (the lease regulation says the taxable lease amount includes "any amount for which credit is given to the lessee by the lessor", which points to trade-in credit being taxed like a down payment; inference, Department confirmation still needed).
- **Still open:** Omaha's wheel tax (only a 2019 newspaper report of $50; the Douglas County Treasurer site refused the agent with 403); which other cities levy a wheel tax; whether a manufacturer lease incentive used as a cap cost reduction is taxable.
- **Corrections to the note:** 3 (private-party trade-ins are allowed; the next-model-year rule in 60-3,187(6) and 60-3,190(9); the LB650 gap). One addition worth acting on: the Department has already published the January 1, 2027 rate table, with three changes (Eagle and Hay Springs to 1.5%, Winside new at 1.0%).

## Results

### R1. Omaha wheel tax (Unverified item 1): still open

- No City of Omaha or Douglas County primary page was read.
  `https://treasurer.douglascounty-ne.gov/` (redirected from `https://www.dctreasurer.org/`) returned 403 to the agent; per the contract that is a stop, so it was not retried another way.
- Secondary, opened: the Omaha Daily Record, "Omaha Mulls Options to Fix City Roadways, Including Bond Issue, Wheel Tax Increase", published 2019-07-31, reports Mayor Stothert saying "the city could look to increase its wheel tax, which is currently $50" and that "Raising it to the $74 that Lincoln charges would bring in an additional $11 million".
  That is a 2019 figure from a newspaper, not a current primary source.
- Searched: "Omaha wheel tax amount passenger vehicle city of Omaha"; "Douglas County Treasurer Nebraska wheel tax City of Omaha $50 registration fees"; "wheel tax" Omaha budget restricted to cityofomaha.org, dctreasurer.org and douglascounty-ne.gov (no pages from those sites were indexed).
- Check that would settle it: the Douglas County Treasurer's fee page opened by Amelia in a browser, the Omaha Municipal Code section on the wheel tax, or a registration renewal notice for an Omaha address.

### R2. Lincoln wheel tax, vehicle types and currency (Unverified item 2): partly settled

- The City of Lincoln's [Wheel Tax page](https://lincoln.ne.gov/WheelTax) (undated; read 2026-12-02) says "A car owner pays $74 per year in Wheel Tax" and links "Lincoln Municipal Code 3.20 - Street Improvement Vehicle Tax".
- The [wheel tax fact sheet](https://lincoln.ne.gov/files/sharedassets/public/v/6/ltu/transportation/wheel-tax-fact-sheet.pdf) is headed "Updated 2023" and "FY 2022/2023", and gives the same "$74 per year" for "A car owner", split $11, $26 and $37 across three funds.
  It gives no figures for other vehicle types.
- The code chapter is on [encodeplus](https://online.encodeplus.com/regs/lincoln-ne/doc-viewer.aspx?secid=6971); its table of contents lists "3.20.230 Fee Schedule", "3.20.200 Reduction of Tax" and "3.20.190 Taxation Period", but the section text loads by JavaScript and was not in the downloaded page, so the schedule was not read.
- Still open: the rate for trucks and other types, and whether $74 holds for 2027 renewals.
  Check: open section 3.20.230 in a browser.

### R3. Which other cities levy a wheel tax (Unverified item 3): still open

- The DMV [2025 Motor Vehicle Taxes](https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf) report (data year 2025) still says only "Wheel Tax is charged annually by several cities ranging from $10 to $370", with "TOTAL WHEEL TAX $45,266,591".
- The DMV [Registration Fees and Taxes](https://dmv.nebraska.gov/node/514) page says "Some localities collect additional local fees and taxes. Contact your County Treasurer's office for more information."
- No consolidated list was found.
  Searched as in R1, plus the DMV pages above.
  A search summary attributed a "$50 to $370" range to the DMV's 2018 report (snippet only, not opened).

### R4. Who pays the yearly motor vehicle tax and fee on a leased car (Unverified item 4): settled

- The DMV's Nebraska County Treasurer's Manual, Registration ([RegManual.pdf](https://dmv.nebraska.gov/sites/dmv.nebraska.gov/files/doc/dvr/county/RegManual.pdf); pages marked "Revised 12/2014"; PDF modified 2017-06-13), page 2-16, "Leased Vehicles": the title is issued in the lessor's name, and "To register the vehicle the lessee must then present: A copy of lease agreement; Acceptable proof of insurance; and, Payment of applicable registration fees and taxes."
  It adds "The date of lease agreement determines start of registration period."
- Same manual, page 6-2: "Upon termination of a lease agreement, whoever paid motor vehicle registration fees and taxes may make application ... for a refund or credit of the unused portion".
- [Neb. Rev. Stat. 60-395](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-395) (last amended Laws 2025, LB398) gives the refund or credit to "the registered owner or lessee", including "(e) Upon a trade-in or surrender of a motor vehicle under a lease", and (3) applies the credit to a new vehicle the "transferor or lessee acquires ... at the time of the transfer, trade-in, or surrender".
- [316 NAC 1-019.04A](https://revenue.nebraska.gov/sites/default/files/doc/legal/regs/1-019.pdf) (Department of Revenue copy, undated) excludes from the taxable lease amount "any amount paid by the lessee to the county treasurer ... for in lieu of property tax", which fits the lessee paying the motor vehicle tax directly.
- Conclusion: the lessee pays the motor vehicle tax, motor vehicle fee and registration fee at the county treasurer each year.
  Whether a lessor folds these into the payment instead is a lease-contract matter the sources do not address; the manual is from 2014 to 2015 and older than the current statutes, though 60-395 says the same thing.
- For the app: model these yearly costs as paid by the lessee in a lease, the same as for an owner, and do not tax them as part of the lease payment.

### R5. Does a trade-in of an owned car reduce the tax on a new lease (Unverified item 5): partly settled, Department confirmation still open

- [Form 6, Rev. 9-2025](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf), line 2 instructions: a returned leased vehicle earns no trade-in "on the purchase or lease of another motor vehicle".
  That wording is about the leased car being returned; it does not say how an owned car's trade-in affects lease tax.
- In an operating lease the tax is on the lease receipts, not on the vehicle's price: the lessor buys for resale ([316 NAC 1-019.03](https://revenue.nebraska.gov/sites/default/files/doc/legal/regs/1-019.pdf)).
- 316 NAC 1-019.04: "The total amount for which the motor vehicle is leased includes any services which are a part of the lease and any amount for which credit is given to the lessee by the lessor."
- Inference (not stated by any source): trade-in equity credited toward a lease is part of the taxable lease amount, taxed like a cash down payment, so it does not reduce the tax the way a trade-in reduces tax on a purchase.
  This would make a trade-in worth less tax saving toward a lease than toward a purchase.
- Still needs the Department of Revenue to confirm (phone or email, which the contract leaves to Amelia).

### R6. Manufacturer lease incentives used as cap cost reduction (Unverified item 6): still open

- 1-019.04 taxes credit "given to the lessee by the lessor"; a manufacturer's lease cash is paid by the manufacturer, and no source read says whether it counts.
- The [County Treasurers instructions (Rev. November 2021)](https://revenue.nebraska.gov/sites/revenue.nebraska.gov/files/doc/info/6-191.pdf), "Manufacturer's Rebate", covers rebates on purchases only.
- Searched: the lease guide, 1-019, the county treasurer instructions, the Department's FAQ page ([revenue.nebraska.gov/node/87](https://revenue.nebraska.gov/node/87); no lease or rebate item).
  Department-only question; stays open.

### R7. Is the June 2014 lease guide still current (Unverified item 7): settled

- The Department's [Sales and Use Tax Information Guides](https://revenue.nebraska.gov/node/365) page (read 2026-12-02) lists "Leased Motor Vehicles (10/2014)", linking the same 6-373.pdf; no newer lease guide is listed.
- The PDF at [6-373.pdf](https://revenue.nebraska.gov/files/doc/info/6-373.pdf) still opens dated "June 2014" (the listing says 10/2014; both reported).
- The County Treasurers instructions of November 2021 repeat the same buy-out and lessor's-option rules (printed page 3, PDF page 7; corrected from "page 6" by the integrating session 2026-12-02 after a raw-text check: buy-out tax due "upon registration of the motor vehicle or within 30 days from the purchase date ... whichever comes first"; lessor's option for leases of "one year or more").

### R8. Proration for partial years and mid-year used-car purchases (Unverified item 8): settled

- [60-3,184(5)](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C184) (last amended Laws 2017, LB263): "Registration period means the period from the date of registration pursuant to section 60-392 to the first day of the month following one year after such date."
- Registration Manual page 2-2: "The registration period begins: From the date of transfer of title"; page 2-11: registrations are annual "with the length of the registration period determined by the acquisition date of the vehicle as recorded on the certificate of title, unless the vehicle is leased or the registrant has elected to use the multiple vehicle registration option".
- So a buyer of a new or used car pays a full year of motor vehicle tax, fee and registration from the purchase date; there is no proration on purchase.
- The seller's unused months come back to the seller, not the buyer: [60-395](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-395)(1)(a) refunds "that part of the unused fees and taxes ... based on the number of unexpired months remaining in the registration period" on transfer of ownership; (2) "If the date of the event falls within the same calendar month in which the motor vehicle or trailer is acquired, no refund shall be allowed for such month"; (3) when the seller acquires another vehicle at the same time (a trade-in), the credit is applied to that vehicle's fees and taxes; (4) the claim must be made within 60 days; (8) "No refund of less than two dollars shall be paid."
- The only partial-year charge found is the owner's choice to align several vehicles to one month (manual page 2-17: "a vehicle purchased in June and the customer wishes the registration to expire in January, the system will calculate the fees to indicate 7 months").
- Also read in 60-3,187 and 60-3,190 (not in the note): a car "newer than the current model year by the manufacturer's designation" pays the initial motor vehicle tax in the first registration period and "ninety-five percent of the initial motor vehicle tax in the second registration period" (60-3,187(6)), and "the initial motor vehicle fee for six registration periods" (60-3,190(9)).
- For the app: when a car is sold or traded mid-year, credit back the unexpired whole months of that year's tax and fees (months after the month of sale); a dealer trade-in applies the credit to the new car's first-year bill.
  This changes the holding-period total by up to most of a year's tax.

### R9. What "value when new" includes (Unverified item 9): settled

- [60-3,188(2)](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C188) (last amended Laws 2007, LB286): "The value when new is the manufacturer's suggested retail price for such new automobile or motor vehicle of that year using the manufacturer's body type and model with standard equipment and not including transportation or delivery cost."
- 60-3,188(1): the DMV determines MSRPs "using appropriate commercially available electronic information".
  (4) an affected person may object "not more than fifteen days before and not later than thirty days after the registration date".
- 60-3,184 (definitions) does not define it; the definition is in 60-3,188.
- For the app: the input is base MSRP for the trim, without options and without destination; label it that way, because the window sticker total (with options and destination) can put a car one $2,000 band higher.

### R10. What LB650 (2025) changed in 60-3,185 (Unverified item 10): settled, with one gap

- [LB650 slip law](https://www.nebraskalegislature.gov/FloorDocs/109/PDF/Slip/LB650.pdf), "Approved by the Governor May 6, 2025": Sec. 10 amends 60-3,185, and the title says "to change a motor vehicle tax exemption and a property tax exemption relating to certain disabled veterans".
  Sec. 11 rewrites 77-202.23 so that "Disabled veteran has the same meaning as in 5 U.S.C. 2108, as such section existed on January 1, 2025", replacing a definition limited to veterans who lost the use of, or had amputation of, extremities.
  Sec. 59: Sections 10 to 13 (among others) "become operative on January 1, 2026".
- The [fiscal note, Revision 02, April 29, 2025](https://www.nebraskalegislature.gov/FloorDocs/109/PDF/FN/LB650_20250429-103322.pdf) says the bill aligns the definitions with "the more expansive federal definition", so "more veterans would qualify as exempt from motor vehicle tax for one personal vehicle"; the DMV estimated about 40,000 users, an average saving of $450, and a total reduction of $18 million.
- The DMV news release [Disabled Veteran Motor Vehicle Tax, Fee Exemption Goes into Effect Jan. 1](https://dmv.nebraska.gov/node/2950) (December 1, 2025) lists the two definitions (service-connected disability "including those rated at 0%", or receiving VA compensation, disability retirement or pension), and says the request "must occur within 30 days after purchase of a vehicle"; the fee is exempt too (60-3,190(1) exempts from the fee any vehicle exempt from the tax).
- Gap: the slip law's struck and inserted words inside 60-3,185 itself are shown by formatting that `pdftotext` drops, and the prior text on law.justia.com returned 403, so the exact wording change within 60-3,185(2) was not seen.
  The effect (who qualifies) is settled from Sec. 11 and the fiscal note.

### R11. Good Life Districts (Unverified item 11): settled, small residual

- [77-2701.02](https://www.nebraskalegislature.gov/laws/statutes.php?statute=77-2701.02) (last amended Laws 2025, LB707): "(7) Commencing October 1, 2025, the rate of the sales tax levied pursuant to section 77-2703 shall be five and one-half percent", with no Good Life exception after that date.
- The [July 1, 2026 rate table](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_07-01-2026.pdf) still shows "GLD - Opted-In Avenue One Retailer" at 2.75%, "for certain taxable transactions ... made by an Opted-In GLD Avenue One Retailer (GLD 801-801) only"; all other districts are at 5.5%.
  The provision behind that one retailer class was not read.
- Vehicle sales tax follows the registration address (note, finding 1), and these districts are retail developments, so the assumption that they are irrelevant to a household buyer holds.
  Residual, not checked: whether a car bought from a dealer that is an opted-in Avenue One retailer gets 2.75%; check the LB707 text or the Department.

### R12. The 2.5% maximum local rate versus 2.0% in the rate file (Unverified item 12): settled

- [77-27,142(1)](https://www.nebraskalegislature.gov/laws/statutes.php?statute=77-27%2C142) (last amended Laws 2024, First Spec. Sess., LB34): a municipality other than a city of the metropolitan class may impose "one-half percent, one percent, one and one-half percent, one and three-quarters percent, or two percent"; "Any city of the metropolitan class" may impose "one-half percent, one percent, or one and one-half percent".
  Rates above 1.5% need a vote and an interlocal agreement and generally end within ten years (subsections (2) and (3)).
- [13-319](https://www.nebraskalegislature.gov/laws/statutes.php?statute=13-319): a county may impose 0.5%, 1% or 1.5% only "outside any incorporated municipality which has adopted a local sales tax", and not while it imposes a 77-6403 tax.
- [77-6403](https://www.nebraskalegislature.gov/laws/statutes.php?statute=77-6403) (Laws 2019, LB472): a county with "a qualified judgment in excess of twenty-five million dollars" may impose 0.5% "within the county" (that is, inside cities too) to pay the judgment; the page shows "Termination Date: January 1, 2027".
- So the highest legal combination is a 2.0% city plus a 77-6403 county tax, 2.5% local; that is the likely source of the DMV's "up to 2.5%" (inference: the DMV does not cite a statute).
  No 77-6403 tax appears in the July 1, 2026 or January 1, 2027 tables; the only county tax listed is Dakota County's 0.5% outside municipalities.
- The Q4 2026 rate file count of 39 places at 2.0% was re-checked: the file (`NER2026Q4SEP09_WITH_HEADER.csv`) has 270 current place rows, 3 at 0.5%, 87 at 1.0%, 140 at 1.5%, 1 at 1.75%, 39 at 2.0%.
  A first parse of the July PDF found 38; the difference was the agent's parser missing Humphrey (FIPS 23480, 2.0%), whose row is printed "7.5 %" with a stray space; the sources agree.
- New: the [January 1, 2027 table](https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_01-01-2027.pdf) is published; compared with July 1, 2026, Eagle goes from 1.0% to 1.5%, Hay Springs from 1.0% to 1.5%, and Winside is new at 1.0%.
  Omaha (1.5%), Lincoln (1.75%), Bellevue (1.5%), Grand Island (2.0%) and Kearney (1.5%) are unchanged.
  No January 2027 data zip was listed on the [rates page](https://revenue.nebraska.gov/businesses/sales-and-use-tax-rates-and-boundary-files-downloading) on 2026-12-02 (Q1 to Q4 2026 zips only).
- For the app: valid local rates are 0 to 2.0% today; a cap check at 2.5% would match the statutes but accept a rate no place charges.

### R13. 60-3,191 effective date (Unverified item 13)

- Already resolved by the integrating session on 2026-12-01 ("Effective Date: July 18, 2026" on the raw statute page); not re-checked here.

### R14. Plates per passenger car and how often they are replaced (Unverified item 14): settled

- [60-3,100](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C100) (last amended Laws 2026, LB972): "(2)(a) This subsection applies on and before December 31, 2028. (b) Except as otherwise provided in this subsection, two license plates shall be issued for every motor vehicle."
  "(3)(a) This subsection applies on and after January 1, 2029. (b) One license plate shall be issued for every registered motor vehicle or trailer."
  Until then, a car built without a front bracket can have one plate for "an additional annual nonrefundable registration fee of fifty dollars plus the cost of the decal".
- [60-3,101(1)](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C101): "License plates shall be issued every six years beginning with the license plates issued in the year 2005", so 2023 and 2029 are issue years; validation decals in other years.
- [60-3,102(1)](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C102): the plate fee is set by the department to cover plates and decals and "shall not exceed eight dollars"; the DMV page still lists "$4.10 - Plate Fee per plate" (read 2026-12-02).
- For the app: plate cost is $4.10 times 2 plates for a car first registered (or re-plated) through 2028, then $4.10 times 1 at the 2029 reissue and after; a car keeping its plates pays nothing in other years.
  Whether a buyer of a used car keeps the seller's plates is not settled here (60-395(6) speaks of "reassignment of license plates ... to another motor vehicle", the seller's plates moving with the seller).

### Re-checked figures (from the note, against raw text, 2026-12-02)

- DMV [Registration Fees and Taxes](https://dmv.nebraska.gov/node/514): $15.00 registration fee for passenger and leased vehicles; $0.50, $2.00, $1.50 and $1.50 per-registration fund fees; $4.10 plate fee; $150.00 and $75.00 alternative fuel fees: all as in the note.
- [60-3,187](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187): age fractions and the base-tax table as in the note (the $34,000 to $35,999 row is $580; $100,000 and over is $1,900).
- [60-3,190](https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190): fee bands $5, $20, $30 and factors 1.00, .70, .35, with the $5 band excluded from scaling: as in the corrected note.

## Corrections to existing notes

All in `cairns/car-shopping/research/2026-12-01-nebraska-taxes-fees.md`.

1. **Line 56** (finding 3), old text: "the trade-in allowance only exists in a sale where a vehicle is "taken in trade at the time of the sale" (Form 6 line 2), which in practice means a dealer (the private-sale case is an inference, see Unverified)."
   New text: "a trade-in allowance also applies between individuals: "When a motor vehicle is traded between individuals, the only valid trade-in allowance that may be used as a deduction when computing the tax base is that given for another motor vehicle, motorboat, or ATV/UTV", and the trade "must occur at the time of the sale" (Instructions for County Treasurers, Rev. November 2021, page 7)."
   Source: https://revenue.nebraska.gov/sites/revenue.nebraska.gov/files/doc/info/6-191.pdf .
   Knock-on: line 130 ("no trade-in credit" for private-party purchases) should say a private-party trade-in counts when one vehicle is swapped for another at the time of sale.
2. **Line 82** (finding 5), old text: "a vehicle newer than the current model year has its own rule in (6), not read in full."
   New text: "a vehicle newer than the current model year pays the initial (first-year) tax in its first registration period and 95% of it in the second (60-3,187(6)), and the initial motor vehicle fee for six registration periods (60-3,190(9))."
   Source: the two statute pages, read 2026-12-02.
3. **Line 84** (finding 5), old text: "last amended Laws 2025, LB650; what LB650 changed was not identified".
   New text: "last amended Laws 2025, LB650, operative January 1, 2026, which widened "disabled veteran" to the federal definition in 5 U.S.C. 2108 (through 77-202.23), so more veterans qualify for the one-vehicle exemption from the tax and fee."
   Source: R10.

Additions, not corrections (the note's text is not wrong, but is now incomplete):

- Line 73: replace "was not stated in any source opened (see Unverified)" with the R4 finding (the lessee pays at registration).
- Line 86: replace "whether first registrations are prorated elsewhere was not found" with the R8 finding (no proration; seller refund or trade-in credit for unexpired months).
- Line 97: replace "was not checked" with R14 (two plates through 2028, one from 2029; reissue every six years).
- Line 150 and 153: settled by R9 and R12.
- Line 33: the January 1, 2027 table adds the R12 changes (Eagle, Hay Springs, Winside).

## Still unverified

- Omaha's current wheel tax (2019 newspaper: $50). Check: the Douglas County Treasurer fee page in a browser, or the Omaha Municipal Code.
- Lincoln's wheel tax for vehicle types other than cars, and for 2027. Check: Lincoln Municipal Code 3.20.230 in a browser.
- Which other Nebraska cities levy a wheel tax, and how much. Check: each county treasurer; no list found.
- Whether owned-car trade-in credit toward a lease is taxed as part of the lease (inferred yes from 316 NAC 1-019.04). Check: Department of Revenue, 800-742-7474.
- Whether a manufacturer lease incentive applied as a cap cost reduction is taxable. Check: Department of Revenue.
- Whether the lessor or the lessee bears the motor vehicle tax economically under a typical lease contract (the lessee pays it at registration; a lease may reimburse or build it in). Check: a sample lease contract from a Nebraska dealer.
- Whether an opted-in Avenue One retailer selling a car charges 2.75% state tax. Check: LB707 (2025) text or the Department.
- The exact words LB650 struck and inserted in 60-3,185(2). Check: open the slip law PDF in a viewer that shows strike-through.
- Whether Omaha is the only city of the metropolitan class (so the only city capped at 1.5%): from memory, not checked. Check: Neb. Rev. Stat. 14-101.
- The Registration Manual used for R4 and R8 dates from 2014 to 2015 (PDF modified 2017); the statutes read on 2026-12-02 agree with it on the points used, but a newer manual was not looked for. Check: the DMV county treasurer resources page.

## Blocked or unread

- `https://www.dctreasurer.org/` and `https://treasurer.douglascounty-ne.gov/` (Douglas County Treasurer): 403 to the agent on 2026-12-02; not retried. Matters for Omaha's wheel tax.
- `https://law.justia.com/codes/nebraska/chapter-60/statute-60-3-185/`: 403 ("Just a moment... Enable JavaScript and cookies"); not retried. Would have shown the pre-2026 wording of 60-3,185.
- `https://online.encodeplus.com/regs/lincoln-ne/doc-viewer.aspx?secid=6971` (Lincoln Municipal Code 3.20.230): returned 200 but the section text loads by JavaScript and was not in the page.
- `nebraskalegislature.gov` (without `www.`) reset the connection several times for statute pages and the LB650 slip law; the same pages downloaded from `www.nebraskalegislature.gov`. This was a transport failure, not a refusal (no HTTP status came back), so the agent used the site's other hostname; listed here so the integrating session can judge it.
- Not used: the DMV Vehicle Tax Estimator (`https://eDmv.Nebraska.gov/TAP/?link=FeeEstimator`, also `http://www.nebraska.gov/dmv/vte/dmv.cgi`): it is a form, and the contract forbids form submissions. It would be the best cross-check of the app's yearly-cost formula, entered by hand by Amelia.
- Not opened: the LB207 (2026) slip law (not needed for any item here).

## Deferred and open questions

- Whether to email or call the Department of Revenue about lease trade-in credit (R5) and manufacturer lease incentives (R6): Amelia decides; the contract forbids the agent from contacting anyone.
- Whether the app should credit back unexpired months of tax and fees when a car is sold or traded during the holding period (R8), or ignore it as small: Amelia decides; it can be most of a year's motor vehicle tax for a car sold just after renewal.
- Whether the app models the one-plate option ($50 a year extra through 2028) for cars without a front bracket (R14): Amelia decides; probably out of scope.
- Whether the "MSRP when new" input is labelled as base MSRP without options or destination (R9), which users may not have to hand: Amelia decides how to word the input and whether to warn about band edges.
- Whether to ship the January 1, 2027 table now (it is published as a PDF; the matching data zip was not yet listed on 2026-12-02): falls under the note's open "how often to refresh the local rate list" question, Amelia's.
- Whether Amelia wants to open the Douglas County Treasurer page and Lincoln code 3.20.230 herself to settle R1 and R2.
- Disabled-veteran exemption (R10) as an input: already deferred in the note to Amelia; LB650 makes it apply to many more veterans from 2026, which may change that call.

## For other parts

- Part E (fixtures): a next-model-year car pays 100% then 95% of the first-year base tax (60-3,187(6)) and the full first-year motor vehicle fee for six registration periods (60-3,190(9)); a fixture could catch an engine that applies the age table to it.
- Part E (fixtures): plate fee is $4.10 per plate, two plates through 2028 and one from 2029 (60-3,100); the input for the tax band is base MSRP excluding destination (60-3,188(2)).
- Part E (fixtures): private-party trade-ins reduce the tax base too (county treasurer instructions 2021, page 7).
- Part A (leasing): in Nebraska, trade-in equity credited to a lease probably counts as taxable lease amount under 316 NAC 1-019.04 (inference); the lessee pays the yearly motor vehicle tax and fees at registration.
- Part F (platform): the local rate data is a CSV in a quarterly zip (about 5 MB zipped; the address-level file inside is about 97 MB, the rate file 22 KB), plus a PDF table per quarter; only the small rate file and a FIPS-to-city mapping are needed.

## Sources

All accessed 2026-12-02.

- https://dmv.nebraska.gov/sites/dmv.nebraska.gov/files/doc/dvr/county/RegManual.pdf : Nebraska DMV, County Treasurer's Manual, Registration (pages revised 2012 to 2015; PDF modified 2017-06-13); downloaded, pdftotext.
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C184 : 60-3,184, definitions (Laws 2017, LB263).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C185 : 60-3,185, exemptions (Laws 2025, LB650).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C186 : 60-3,186, payment and distribution (Laws 2016, LB977).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C187 : 60-3,187, tax schedules (Laws 2019, LB270).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C188 : 60-3,188, value when new (Laws 2007, LB286).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C190 : 60-3,190, motor vehicle fee (Laws 2019, LB156).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-395 : 60-395, refund or credit (Laws 2025, LB398).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C100 : 60-3,100, plates (Laws 2026, LB972).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C101 : 60-3,101, six-year plate issue (Laws 2025, LB398).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=60-3%2C102 : 60-3,102, plate fee (Laws 2025, LB97).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=77-27%2C142 : 77-27,142, municipal sales tax (Laws 2024, First Spec. Sess., LB34).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=13-319 : 13-319, county sales tax (Laws 2019, LB472).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=77-6403 : 77-6403, qualified-judgment county tax (Laws 2019, LB472; termination date January 1, 2027).
- https://www.nebraskalegislature.gov/laws/statutes.php?statute=77-2701.02 : 77-2701.02, state sales tax rate (Laws 2025, LB707).
- https://www.nebraskalegislature.gov/FloorDocs/109/PDF/Slip/LB650.pdf : LB650 (2025) slip law, approved May 6, 2025.
- https://www.nebraskalegislature.gov/FloorDocs/109/PDF/FN/LB650_20250429-103322.pdf : LB650 fiscal note, Revision 02, April 29, 2025.
- https://dmv.nebraska.gov/node/2950 : DMV news release, December 1, 2025, disabled veteran exemption.
- https://dmv.nebraska.gov/node/514 : DMV, Registration Fees and Taxes (undated, footer 2026).
- https://dmv.nebraska.gov/sites/default/files/doc/data/MV-Revenue/2025_MV_Taxes%26Fees.pdf : DMV, 2025 Motor Vehicle Taxes (data year 2025).
- https://revenue.nebraska.gov/sites/default/files/doc/legal/regs/1-019.pdf : 316 NAC 1-019, rental or lease of vehicles (Department copy, undated).
- https://revenue.nebraska.gov/files/doc/info/6-373.pdf : Nebraska Sales Tax on Leased Motor Vehicles, June 2014 (redirects to the sites/default path).
- https://revenue.nebraska.gov/node/365 : Department of Revenue, Sales and Use Tax Information Guides list (undated).
- https://revenue.nebraska.gov/sites/revenue.nebraska.gov/files/doc/info/6-191.pdf : Instructions for County Treasurers, Rev. November 2021 (page footer November 15, 2021).
- https://revenue.nebraska.gov/node/87 : Department of Revenue, Sales and Use Tax FAQs (undated).
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2025/salestax/f_6.pdf : Form 6, Rev. 9-2025.
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_07-01-2026.pdf : Local rates effective July 1, 2026.
- https://revenue.nebraska.gov/sites/default/files/doc/tax-forms/2026/salestax/slstax_rates_01-01-2027.pdf : Local rates effective January 1, 2027.
- https://revenue.nebraska.gov/businesses/sales-and-use-tax-rates-and-boundary-files-downloading : rate file listing (Q1 to Q4 2026 zips).
- https://revenue.nebraska.gov/sites/default/files/doc/NETaxData_2026Q4.zip : Q4 2026 rate data (files dated 2026-09-09).
- https://lincoln.ne.gov/WheelTax : City of Lincoln, Wheel Tax (undated).
- https://lincoln.ne.gov/files/sharedassets/public/v/6/ltu/transportation/wheel-tax-fact-sheet.pdf : City of Lincoln wheel tax fact sheet, "Updated 2023".
- https://online.encodeplus.com/regs/lincoln-ne/doc-viewer.aspx?secid=6971 : Lincoln Municipal Code chapter 3.20 (table of contents only readable).
- https://omahadailyrecord.com/content/omaha-mulls-options-fix-city-roadways-including-bond-issue-wheel-tax-increase : Omaha Daily Record, July 31, 2019 (secondary).
