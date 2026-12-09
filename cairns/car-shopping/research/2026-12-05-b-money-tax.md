# Options review B: money and tax (Financing, Leasing, Nebraska)

Written 2026-12-05 by Agent B (Claude Code, Claude Opus 5.5) under the task contract "car shopping cost comparer, review the open options and recommend next steps", v1.0.
Covers the 26 threads under the README's "Financing" (9), "Leasing" (6) and "Nebraska" (11) headings in `cairns/car-shopping/README.md`, section "Open threads".
Every recommendation is a recommendation; each thread stays Amelia's decision.
Paths below are relative to `cairns/car-shopping/` unless they start with `/`.
"Judgement" marks a recommendation that rests on reasoning about simplicity or reversibility rather than on evidence in the research files.

## Summary

None of the 26 threads blocks the v0 cost engine.
v0 is pure functions that take APRs, money factors, residuals, fees, tax rates and MSRP as inputs (README, "Proposed build phases" item 1), and the fixtures already pin the loan, lease, money factor, Nebraska sales tax and Nebraska yearly formulas (`fixtures/fixtures.md`, Summary).
The threads in this group decide defaults, help text and settings-table contents for v1, plus a few switches v0 should expose so v1 does not need an engine change.
I recommend closing 10 of the 26 (F3, F4, F7, F8, F9, L1, N4, N6, N7, N10) and deciding the rest with the reversible default given.

The decisions that matter most:

1. **How Experian's tier averages become conservative / typical / generous (F1).**
   Every loan scenario in the tier option comes from it, and the lease money factor scenarios follow from it if L3 is accepted.
   Recommended: typical = the user's tier, conservative and generous = halfway to the next-worse and next-better tier (judgement; Experian publishes averages only).
2. **Lease money factor scenarios derived from the loan APR scenarios divided by 2400 (L3).**
   No published money factor average exists, so this is the only default that does not need a quote; the fixtures show the 2400 rule is close on the Federal Reserve sample lease.
3. **The two Nebraska lease-tax questions for the Department of Revenue (N5).**
   They are the only open tax rules that change a computed number; until answered, I recommend taxing both trade-in equity and manufacturer lease cash on a lease (the higher-cost reading) behind a switch, and Amelia sending the question.
4. **Refresh cadence for the hand-kept tables (F6 and N1).**
   Both point to a dated settings table refreshed by hand (Experian quarterly when a new quarter appears, Nebraska city rates yearly), which fits the platform memo's recommendation; Agent A's platform decision sets where the table lives.
5. **Fed-rate option details (F5).**
   Store both the 60- and 72-month G.19 values and pick by loan term; use Experian's tier gap as the used-car adder.
   This depends on Agent A's "Fed rate" thread for how the value gets into the app.

## Threads

### Financing

#### F1. Tier mapping

> "How to map Experian's tier averages to conservative / typical / generous: the next-worse tier, the user's own tier and the next-better tier, or a fixed spread around the user's tier."

- **Options:**
  (a) Adjacent tiers: conservative = next-worse tier, typical = own tier, generous = next-better tier.
  For a prime borrower buying new this gives 9.71% / 6.15% / 4.41% (Q2 2026); the bands are wide and uneven, and super prime has no better tier and deep subprime no worse one.
  (b) Fixed spread: own tier plus or minus a set number of points (for example 1.0: 7.15% / 6.15% / 5.15%); simple, but the spread size has no source.
  (c) Halfway to adjacent tiers: conservative and generous are the midpoints between the own tier and the next-worse or next-better tier (prime new: 7.93% / 6.15% / 5.28%, my arithmetic); at the ends, mirror the one available gap (super prime new: 5.28% / 4.41% / 3.54%).
- **Recommendation:** (c), with the band shown on screen and every value editable.
  It uses only published numbers, narrows option (a)'s very wide bands, and handles both end tiers.
  Judgement: Experian publishes tier averages, not ranges within a tier, so no option is evidence-based on its width.
- **Evidence:** `research/2026-12-01-financing.md`, Finding 1 (Q2 2026 tier table) and "Implications for the app", first item ("Tier table default"), which proposes option (a) and says Experian publishes averages only.
- **Blocks v0?** No. The v0 engine takes three APRs as inputs; the mapping is a small settings-layer function that can be added in v1 (or in v0 as one extra pure function with its own test).
- **Reversible?** Yes; it changes defaults only.

#### F2. New-rate or used-rate eligibility

> "Whether the app decides new-rate or used-rate eligibility by a default rule (model year, never titled, mileage cap; lenders differ) or asks the user."

- **Options:**
  (a) A coded lender-style rule (current or previous model year, never titled, under about 7,500 to 10,000 miles).
  (b) Ask the user, with no default.
  (c) Default the rate class to the purchase type the user already enters (new car = new rate, used car = used rate), with a visible override and help text saying some lenders give new rates to late-model used cars.
- **Recommendation:** (c).
  Lenders' cutoffs differ widely (odometer caps from 5,000 to 30,000 miles, calendar cutoffs, and one credit union whose two pages disagree), so any coded rule is wrong for many lenders, while the purchase type is already an input.
  Judgement on simplicity; the evidence only shows that no single rule is right.
- **Evidence:** `research/2026-12-01-financing.md`, Finding 2 (Bank of America, Navy Federal, Direct, OUCU, Allegacy, Visions definitions) and "Implications for the app", item "Vehicle age as an input to rate"; `research/2026-12-02-verify-financing-leasing.md`, F9 (Visions FCU's FAQ and rate sheet conflict).
- **Blocks v0?** No; the engine takes the APR, not the class.
- **Reversible?** Yes.

#### F3. Used-car age surcharge

> "Whether to add a used-car age surcharge, given that only one lender's rate sheet was read."

- **Options:**
  (a) A default surcharge table by vehicle age, from Cobalt's sheet.
  (b) An optional hand-entered adder with no default.
  (c) No surcharge; the tier table's used rates, the Fed option's used adder (F5) and hand entry cover it.
- **Recommendation:** (c) for v1, and close the thread.
  One lender's sheet, which has overlapping labels and a wrong worked example, is not enough for a default, and a no-default adder duplicates what hand entry already does.
  If Amelia later wants age sensitivity, it belongs in hand entry help text ("older used cars often get higher rates; one Nebraska credit union's sheet rises about 0.4 to 1.75 points between age bands").
- **Evidence:** `research/2026-12-01-financing.md`, Finding 1 (Cobalt bullet and caveat) and "Implications for the app", item "Vehicle age as an input to rate" (corrected 2026-12-02 figures); `research/2026-12-02-verify-financing-leasing.md`, F4 (bands, and the $823.60 example that does not match 9.89%).
- **Blocks v0?** No.
- **Reversible?** Yes; a surcharge field can be added later without changing the engine.

#### F4. NCUA credit-union-versus-bank comparison

> "Whether to show the NCUA credit-union-versus-bank comparison while its latest quarter is 2025 Q4."

- **Options:** (a) show the NCUA figures; (b) leave them out; (c) one line of help text only ("credit unions often quote lower rates than banks"), without numbers.
- **Recommendation:** (c), and close the thread.
  The figures are a year old, are offered rates rather than averages of loans made, and are not by credit tier, so they cannot feed a scenario; a qualitative note gives the useful message without a stale number.
- **Evidence:** `research/2026-12-01-financing.md`, Finding 3 ("Lender type" bullets: NCUA 2025 Q4, no 2026 quarters) and "Implications for the app", item "Lender type"; `research/2026-12-02-verify-financing-leasing.md`, F3 (offered rates, not loans made).
- **Blocks v0?** No.
- **Reversible?** Yes.

#### F5. Fed series and used-car adder

> "Whether the Federal Reserve option uses the 60-month or 72-month series, or the one matching the user's term; and what used-car adder to apply, since the Fed has no used series."

This is two questions.

- **Options, series:** (a) 60-month always; (b) 72-month always; (c) store both and pick by the user's term (60-month series for terms up to 66 months, 72-month above).
- **Options, used adder:** (a) the G.20 finance-company used rate gap; (b) Experian's used-minus-new gap for the user's tier (about 1.9 to 5.6 points); (c) a single all-borrower Experian gap (4.84 points, Q2 2026) when no tier is chosen.
- **Recommendation:** series (c), since storing two numbers costs nothing and the two series sit within about half a point, so the choice matters little; used adder (b) when the user has picked a tier, otherwise (c).
  Label the Fed figure "most common rate quoted by banks", and show that it sits above Experian's prime average (7.17% against 6.15%).
  The cutoff at 66 months is judgement.
- **Evidence:** `research/2026-12-01-financing.md`, Finding 3 ("Term", G.19 60- and 72-month values), Finding 4 (G.19 is new cars only, a quoted rate) and "Implications for the app", items "Used spread when using the Fed rate" and "Fed series to use" (recommends the Experian tier gap over G.20); `research/2026-12-02-verify-financing-leasing.md`, F2 (G.20 borrower mix still an inference).
- **Blocks v0?** No; it sets a default APR.
  It depends on Agent A's "Fed rate" thread (FRED on a server or a hand-refreshed dated value), which decides how the two numbers get in.
- **Reversible?** Yes.

#### F6. Tier table refresh

> "How often to refresh the tier table (quarterly by hand is suggested)."

- **Options:** (a) quarterly by hand; (b) only when Experian posts a new quarter, checked quarterly; (c) yearly; (d) automated scrape.
- **Recommendation:** (b): check once a quarter, update when a new quarter is posted, and store the data quarter and page date beside each number, shown in the app.
  An automated scrape is not suitable: the source is a blog table, not a feed, and experian.com refused the verify agent on 2026-12-02 (the research agent had read it the day before), so a refresh may need Amelia to open the page herself.
- **Evidence:** `research/2026-12-01-financing.md`, Finding 4 (lag of one to two quarters) and "Implications for the app", item "Refresh cadence"; `research/2026-12-02-verify-financing-leasing.md`, "Blocked or unread" (Experian 403 on 2026-12-02); `research/2026-12-02-platform-memo.md`, section 1 table (Experian "Not a feed; a blog table").
- **Blocks v0?** No.
  v0 can ship with the Q2 2026 table in the settings file.
- **Reversible?** Yes.

#### F7. Dealer rate markup

> "Whether to model a dealer marking up the loan rate above the lender's rate (the mechanism is now sourced from the CFPB; no typical size is, so it would be a hand-entered spread with no default)."

- **Options:** (a) a hand-entered markup field with no default; (b) no field, plus help text explaining the buy rate and dealer markup, with the advice to compare a dealer quote against a pre-approval; (c) a default markup (no source for a size).
- **Recommendation:** (b), and close the thread.
  A markup field with no default adds nothing the hand-entry APR option does not already do: a dealer's quote, markup included, is just the APR the user types in.
  The useful part is the explanation, which the CFPB sources support.
- **Evidence:** `research/2026-12-02-verify-financing-leasing.md`, F10 (CFPB mechanism, Public Law 115-172, size not found); `research/2026-12-01-financing.md`, "Unverified", last item (Follow-up F10).
- **Blocks v0?** No.
- **Reversible?** Yes.

#### F8. Certified pre-owned rates

> "Whether certified pre-owned stays "used" for rates by default (one credit union may discount CPO by 0.25%, unconfirmed)."

- **Options:** (a) CPO = used for rates, with an optional captive promotional APR entered by hand; (b) a CPO discount default (0.25%, unconfirmed, one lender).
- **Recommendation:** (a), and close the thread.
  It holds on all six lender pages opened; the only counterexample is a snippet from one credit union, and a captive CPO promotion (the real CPO advantage found) is a hand-entered APR anyway.
- **Evidence:** `research/2026-12-01-financing.md`, Finding 2 ("Certified pre-owned" bullets, Mazda 3.9% promotion) and "Implications for the app", item "CPO"; `research/2026-12-02-verify-financing-leasing.md`, F1.
- **Blocks v0?** No.
- **Reversible?** Yes.

#### F9. Cobalt sheet errors

> "For the used-car age surcharge thread: Cobalt's sheet, the only example, has an arithmetic error in its own loan example and overlapping row labels."

- **Options:** (a) keep Cobalt as the surcharge example; (b) drop it as a default source, keep it only as help-text illustration; (c) look for more lender sheets.
- **Recommendation:** close together with F3.
  If F3 is closed with no surcharge, this thread has nothing left to decide; the page's worked example is already excluded from the fixtures.
- **Evidence:** `research/2026-12-02-verify-financing-leasing.md`, F4 (labels in the page itself; $823.60 against $759.29) and "For other parts" (do not use as a test case).
- **Blocks v0?** No.
- **Reversible?** Yes.

### Leasing

#### L1. Lease fee defaults

> "Lease fee defaults: drop $475 (it is Ford's balloon-loan fee, not a lease fee), keep $395 as the default disposition fee (Stellantis; GM Chevrolet 2025 "up to $395"), and add Hyundai's $400 (2018 document)."

- **Options:** (a) accept as written; (b) $395 default with Hyundai's $400 as a help-text figure rather than a second default; (c) no default, user enters the contract figure.
- **Recommendation:** (b), and close the thread.
  Drop $475 (settled as not a lease fee); default the disposition fee to $395 with a "waived if I lease or buy the same brand again" switch; list the known figures in help text (Stellantis $395, Chevrolet 2025 up to $395, Hyundai $400 from a 2018 document, Federal Reserve sample form $400).
  A second default would need a brand selector, which v1 does not otherwise need.
  Leave the acquisition fee blank by default, as the leasing note suggests, since captives mostly do not publish it.
- **Evidence:** `research/2026-12-02-verify-financing-leasing.md`, L4, L5 and L6, and "Deferred and open questions", first item; `research/2026-12-01-leasing.md`, "Acquisition and disposition fees" and "Implications for the app" item 7.
- **Blocks v0?** No; fees are inputs.
- **Reversible?** Yes.

#### L2. Fallback residual band

> "Whether to ship a fallback residual value band at all, since only a secondary source gives a current range."

- **Options:**
  (a) Ship a 50% / 57% / 64% band for 36 months, flagged as secondary (CarWhere).
  (b) No band: the residual is entered from a quote, with CarWhere's range in help text.
  (c) Suggest a residual from the depreciation curve's predicted value at lease end (see L6).
- **Recommendation:** (b) for v1.
  The residual drives the lease payment more than any other input, it is set by each lessor, and the only current range is secondary; a quote is the realistic source when someone is weighing a lease.
  Revisit (c) after L6 and Agent C's price-basis thread are decided.
  Judgement on (b) over (a); the evidence only shows that no primary range exists.
- **Evidence:** `research/2026-12-01-leasing.md`, "Residual values: how they are set and typical ranges" and "Implications for the app" item 5; `research/2026-12-02-verify-financing-leasing.md`, L2 (LeaseGuide range still unconfirmed).
- **Blocks v0?** No; residual is an input.
- **Reversible?** Yes.

#### L3. Money factor scenarios

> "Whether lease money factor scenarios come from the loan APR scenarios divided by 2400, or by hand entry."

- **Options:** (a) derived: each of the three new-car loan APR scenarios divided by 2400; (b) hand entry only; (c) both: derived by default, overridden by a quote's money factor (or APR) entered by hand.
- **Recommendation:** (c).
  No published average money factor exists, so a derived default is the only way to compare a lease without a quote; the 2400 rule gives 8.499% against an actuarial 8.497% on the Federal Reserve sample lease.
  Label the derived figure an approximation, per the Federal Reserve's caution, and note that a captive's promotional lease rate can be far lower (judgement; no source measured it).
- **Evidence:** `research/2026-12-01-leasing.md`, "Money factor and its APR equivalent" (no average found) and "Implications for the app" items 3 and 4; `fixtures/fixtures.md`, "Leases" (informational line on the implied APR).
- **Blocks v0?** No; the money factor conversion is already a fixture group (`fixtures/fixtures.md`, "Money factor and APR").
  Depends on F1, which sets the loan APR scenarios.
- **Reversible?** Yes.

#### L4. Used-car leases

> "Used-car leases (0.26% of used purchases): hand entry only in v1, or left out."

- **Options:** (a) left out of v1; (b) allowed through the same formula with hand-entered residual and money factor, no defaults.
- **Recommendation:** (b).
  The engine formula is the same for a used car, so allowing it costs one UI path; let the residual be entered in dollars as well as percent, since used-vehicle guidebooks use the dollar method.
  If that dollar input is unwanted, (a) is equally reasonable; the 0.26% figure says it will rarely be used.
  Judgement.
- **Evidence:** `research/2026-12-01-leasing.md`, "Used-car leases: do they exist, how common", "Residual values" (Federal Reserve: used guidebooks use the dollar method) and "Implications for the app" item 11.
- **Blocks v0?** No.
- **Reversible?** Yes.

#### L5. Lease features not researched

> "Whether any of these belong in the model (not researched): early termination charges, security deposits, open-end leases, lease transfers, gap coverage, excess wear charges, and a dealer marking up the money factor."

Seven separate items; one recommendation each.

- **Options:** for each, include in v1, include later, or leave out.
- **Recommendation:**
  - Early termination charges: leave out; the comparison assumes the lease runs its full term.
  - Security deposits: leave out of v1; a refundable deposit costs only its opportunity cost, which could reuse the savings-rate input later.
  - Open-end leases: leave out; they put residual risk on the lessee and would need the buy-side depreciation logic.
  - Lease transfers: leave out.
  - Gap coverage: leave out as its own line; if a quote includes it, it is in the cap cost or payment the user enters.
  - Excess wear charges: one optional "expected lease-end charges" input, default $0, beside the disposition fee.
  - Dealer money factor markup: no separate field; the money factor from a quote already includes it, as with loans (F7).
  All judgement: none of these was researched, so the evidence base says nothing for or against them.
- **Evidence:** `research/2026-12-01-leasing.md`, "Deferred and open questions", fourth item (listed as not researched) and "Implications for the app" item 10 (closed-end lessee carries no residual risk); `research/2026-12-02-verify-financing-leasing.md`, L9 (lease markup not found in a primary source).
- **Blocks v0?** No.
- **Reversible?** Yes; each is an additive input.

#### L6. Residuals and the depreciation curve

> "How lessors' residual values relate to the depreciation curve (residuals are a lessor's forecast, may be wholesale, and may be propped up by manufacturer support)."

- **Options:**
  (a) Keep them independent: the residual comes from the quote and drives the lease payment; the depreciation curve drives only the buy side and the buyout decision.
  (b) Use the curve to suggest a residual when no quote exists.
  (c) Independent, plus an informational comparison at lease end: buyout price (residual plus purchase option fee plus Nebraska sales tax) against the curve's predicted value.
- **Recommendation:** (a) now, (c) in the v3 sensitivity views.
  Under a closed-end lease the lessee carries no residual risk, so the residual and the curve answer different questions; the comparison in (c) is the useful link ("the buyout looks cheap or dear against expected market value").
  The comparison needs Agent C's decision on which price the curve describes, because CFPB calls the residual a projected market value while a J.D. Power snippet calls it wholesale.
- **Evidence:** `research/2026-12-01-leasing.md`, "Implications for the app" items 9 and 10; `research/2026-12-02-verify-financing-leasing.md`, L1 (CFPB "projected market value"; J.D. Power "wholesale" snippet only); `research/2026-12-01-depreciation.md`, "Implications" item 4 ("State the price basis in the app").
- **Blocks v0?** No.
- **Reversible?** Yes.

### Nebraska

#### N1. Local sales tax refresh

> "How often to refresh the local sales tax rates: quarterly from the Department of Revenue's rate file, or yearly by hand."

- **Options:** (a) quarterly from the rate zip; (b) yearly by hand; (c) yearly by hand from the rate file, with the user able to override the local rate.
- **Recommendation:** (c).
  Ship the city list from the current rate file stamped with its quarter, refresh it once a year (or whenever the user's own city changes), and keep the local rate editable.
  Changes are rare and small: four small places changed in 2026 and three in the January 2027 table, while Omaha, Lincoln, Bellevue, Grand Island and Kearney did not change.
  When refreshing, take the January 1, 2027 table (published) once its data zip is listed.
- **Evidence:** `research/2026-12-01-nebraska-taxes-fees.md`, Finding 1 (rate file, changes in 2026) and "Implications for the app", first and "Data feeds" items; `research/2026-12-02-verify-nebraska.md`, R12 (January 2027 changes, no zip yet on 2026-12-02) and "For other parts", Part F item (only the 22 KB rate file and a FIPS-to-city mapping are needed).
- **Blocks v0?** No; v0 takes state and local rates as inputs, and the fixtures use Omaha's rate.
- **Reversible?** Yes.

#### N2. Lessor's-option leases

> "Whether to model leases where the lessor has elected to pay tax up front and build it into the price, or always assume tax on each payment."

- **Options:** (a) always tax each payment; (b) (a) plus a switch "my lease contract shows no sales tax on the payment", which sets payment tax to zero and leaves the lessor's tax inside the cap cost the user enters.
- **Recommendation:** (b).
  Tax on each payment is the default the Department's guide describes, and a lessee cannot tell in advance which method a lessor uses; the switch lets a user match a contract that shows no tax line, at the cost of one boolean in the lease function.
  Judgement on adding the switch.
- **Evidence:** `research/2026-12-01-nebraska-taxes-fees.md`, Finding 4 ("Lessor's option", "Long-term leases") and "Deferred and open questions", second item.
- **Blocks v0?** No, but v0's lease tax function should take the tax mode as a parameter (per-payment or none), as `research/2026-12-01-leasing.md`, "Implications for the app" item 6 proposes with `lease_tax_mode`.
- **Reversible?** Yes.

#### N3. Wheel taxes

> "Wheel taxes: include cities beyond Lincoln (Omaha's amount is not yet confirmed from a primary source), or leave it as a user input with a city default."

- **Options:** (a) a researched table of city wheel taxes; (b) a yearly user input with a city default where a primary source exists (Lincoln $74), and no default elsewhere; (c) user input only.
- **Recommendation:** (b).
  No consolidated list exists, so (a) would mean contacting each county treasurer; for other cities, show a visible note ("some Nebraska cities charge $10 to $370 a year; check your county treasurer") and default to $0 only after the user confirms.
  Add Omaha's figure once N9 settles it.
- **Evidence:** `research/2026-12-01-nebraska-taxes-fees.md`, Finding 6 (wheel tax bullets) and "Unverified" first three items; `research/2026-12-02-verify-nebraska.md`, R1, R2 and R3.
- **Blocks v0?** No; the yearly fixture total leaves wheel tax out (`fixtures/fixtures.md`, "Nebraska yearly motor vehicle tax and fee").
- **Reversible?** Yes.

#### N4. Tax paid in another state

> "Whether credit for tax paid in another state matters."

- **Options:** (a) model the credit (needs the other state's rate); (b) leave it out, with one line of help text.
- **Recommendation:** (b), and close the thread.
  For a car registered in Nebraska, the credit only offsets Nebraska tax and is never refunded, so the total tax paid is at least Nebraska's; the app's Nebraska figure is right unless the other state's tax is higher, which help text can say.
  The rule that tax follows the registration address already handles a buyer who shops across a state line.
- **Evidence:** `research/2026-12-01-nebraska-taxes-fees.md`, Finding 1 ("Out-of-state purchases", "Which local rate applies") and "Deferred and open questions", fourth item.
- **Blocks v0?** No.
- **Reversible?** Yes.

#### N5. Lease questions for the Department of Revenue

> "Two lease questions need the Department of Revenue: whether trading in an owned car reduces tax on a new lease, and whether a manufacturer-paid cap cost reduction is taxed."

This is two questions: whether to ask, and what the app assumes until answered.

- **Options, asking:** (a) Amelia emails or calls the Department (800-742-7474 is in the note); (b) do not ask, and keep the assumption labelled.
- **Options, interim defaults:** (a) tax both (trade-in equity and manufacturer lease cash treated like a cash down payment); (b) tax neither; (c) tax trade-in equity, leave manufacturer cash untaxed.
- **Recommendation:** ask (a), since it is one message and settles both, and an agent can draft it for her to send; interim default (a), each behind its own switch.
  For trade-in equity there is a regulation pointing that way (316 NAC 1-019.04 taxes "any amount for which credit is given to the lessee by the lessor"); for manufacturer cash nothing is sourced, so taxing it is judgement chosen because it gives the higher, safer cost estimate.
- **Evidence:** `research/2026-12-02-verify-nebraska.md`, R5 (partly settled, inference) and R6 (still open), and "Deferred and open questions", first item; `fixtures/fixtures.md`, "Deferred and open questions", item "Nebraska lease tax" (no fixture until settled).
- **Blocks v0?** No: v0 can tax amounts due at signing (settled) and expose the two switches; only the Nebraska lease tax fixture waits for the answer.
- **Reversible?** Yes; the switches change defaults.

#### N6. Crediting back unexpired months

> "Whether the app credits back unexpired months of tax and fees when a car is sold or traded mid-period (Nebraska refunds them; it can be most of a year's motor vehicle tax)."

- **Options:** (a) compute the refund by month; (b) leave it out while holding periods are whole years; (c) leave it out entirely.
- **Recommendation:** (b), and close the thread for v1.
  A registration period starts at purchase (or at the lease date) and runs a year, so a car sold after a whole number of years is sold at the end of a registration period and the refund is close to zero; the refund only matters for holding periods in months, which the README's 3, 5, 7 and 10 year views and whole-year lease terms do not use.
  This is my inference from the statute wording in R8, not a sourced statement; reopen it if v1 allows month-level holding periods (for example a 39-month lease).
- **Evidence:** `research/2026-12-02-verify-nebraska.md`, R8 (60-3,184(5) registration period; 60-395 refund of unexpired whole months, none for the month of sale); `research/2026-12-01-nebraska-taxes-fees.md`, Finding 5, last bullet.
- **Blocks v0?** No.
- **Reversible?** Yes.

#### N7. One-plate option

> "Whether to model the one-plate option ($50 a year extra through 2028), probably out of scope."

- **Options:** (a) model it; (b) leave it out.
- **Recommendation:** (b), and close the thread.
  It is an optional $50 for cars without a front plate bracket, ends when Nebraska moves to one plate in 2029, and is a choice rather than a cost difference between cars.
  Keep the plate fee itself ($4.10 per plate, two through 2028, one from 2029) among the one-time fees.
- **Evidence:** `research/2026-12-02-verify-nebraska.md`, R14 and "Deferred and open questions", third item.
- **Blocks v0?** No.
- **Reversible?** Yes.

#### N8. Labelling "MSRP when new"

> "How to label the "MSRP when new" input: the statute means base MSRP with standard equipment, without options or destination, which users may not have to hand; and whether to warn near band edges."

Two questions: the label, and the warning.

- **Options, label:** (a) "MSRP"; (b) "Base MSRP for this trim (standard equipment, no options, no destination)", with help text.
- **Options, warning:** (a) none; (b) show the $2,000 band the value falls in and its tax, and flag when the value is within a small amount of a band edge.
- **Recommendation:** label (b), warning (b).
  The window sticker total can put a car one band higher, which changes the yearly tax by $40 times the age factor; showing the band makes that visible without a separate lookup.
  The size of "near" (for example $500) is judgement.
  Help text can point to the DMV's tax estimator as the authority, since the DMV sets the MSRP it uses.
- **Evidence:** `research/2026-12-02-verify-nebraska.md`, R9 (60-3,188(2) wording; window sticker can move a band); `research/2026-12-01-nebraska-taxes-fees.md`, Finding 5 (the $40 step per $2,000 band) and "Implications for the app", item "Yearly ownership costs".
- **Blocks v0?** No; v0 takes MSRP as a number, and a fixture already catches the negotiated price used as MSRP (`fixtures/fixtures.md`, "Nebraska yearly motor vehicle tax and fee", mistakes caught).
- **Reversible?** Yes.

#### N9. Pages for Amelia to open

> "Whether Amelia opens the Douglas County Treasurer page (refused agents) and Lincoln code 3.20.230 (script-only) herself, to settle Omaha's wheel tax and Lincoln's non-car rates."

- **Options:** (a) open both now; (b) open them when v1's wheel-tax defaults are built; (c) never, and leave wheel tax to the user.
- **Recommendation:** (b).
  On the Douglas County Treasurer's fee page she would look for the current City of Omaha wheel tax for a passenger car (a 2019 newspaper said $50) and for a pickup or SUV if that differs; in Lincoln code 3.20.230 she would look for the rows for passenger cars and light trucks, and whether $74 applies to 2027 renewals.
  Neither is needed before v1, because N3 makes wheel tax an input.
- **Evidence:** `research/2026-12-02-verify-nebraska.md`, R1 and R2, "Blocked or unread" (Douglas County 403; encodeplus script-only) and "Deferred and open questions", sixth item.
- **Blocks v0?** No.
- **Reversible?** Yes.

#### N10. EV tax credit line

> "Whether the plan's "EV tax credits where they apply" line stays, given the federal credit ended for purchases after 2025-09-30."

- **Options:** (a) keep the line; (b) remove it from the plan.
- **Recommendation:** (b), and close the thread: the evidence settles it.
  IRS pages say the new (30D) and commercial (45W, the lease route) credits are "not available for vehicles acquired after Sept. 30, 2025", and Nebraska's Form 6 says the same.
  Reword the README's research summary from "purchases after" to "vehicles acquired after", the IRS wording.
  A future state or federal incentive could come back as a generic "incentive" input, which the rebate input already covers.
- **Evidence:** `research/2026-12-02-verify-financing-leasing.md`, L10 (IRS pages, and the "acquired after" wording note); `research/2026-12-01-nebraska-taxes-fees.md`, Finding 1 ("Federal Clean Vehicle Credit" bullet).
- **Blocks v0?** No.
- **Reversible?** Yes.

#### N11. Disabled-veteran and salvage reductions

> "Whether disabled-veteran and salvage-title reductions to the motor vehicle tax become inputs (LB650 widened the disabled-veteran exemption from 2026, which may change this call)."

Two inputs, decided separately.

- **Options, salvage:** (a) a "salvage brand" checkbox on used cars that reduces the motor vehicle tax by 25%; (b) leave out.
- **Options, exemption:** (a) one "exempt from motor vehicle tax and fee" checkbox (covers the disabled-veteran exemption without asking about it); (b) leave out.
- **Recommendation:** salvage (a), since used cars are in scope and it is a one-line rule; exemption: Amelia's call, as it only matters if it applies to whoever uses the app, and a generic checkbox avoids asking anyone about veteran status.
  Judgement on both.
- **Evidence:** `research/2026-12-01-nebraska-taxes-fees.md`, Finding 5 (60-3,187(8) salvage 25%; 60-3,185 exemption); `research/2026-12-02-verify-nebraska.md`, R10 (LB650 widened the definition; about 40,000 users per the fiscal note; exemption covers tax and fee).
- **Blocks v0?** No.
- **Reversible?** Yes.

## Suggested next steps

1. **Amelia:** decide the five summary items, starting with F1 (tier mapping) and L3 (money factor default), since L3 depends on F1.
2. **Amelia:** confirm the ten threads recommended for closing (F3, F4, F7, F8, F9, L1, N4, N6, N7, N10), so they can come off the README's open list in one edit.
3. **An agent:** draft the Department of Revenue question for N5 (both lease questions in one message, citing 316 NAC 1-019.04 and the 2014 lease guide) for Amelia to send or read on a call; **Amelia** sends it.
4. **An agent, after Agent A's platform decision:** build the v0 functions with the switches named above (lease tax mode per payment or none, N2; trade-in equity and manufacturer lease cash taxable on a lease, N5; salvage reduction, N11), and seed the settings table with Experian Q2 2026 tiers, both G.19 values, the current Nebraska city rates and the statute tables, each with its source date.
5. **An agent, when v0 exists:** add the Nebraska lease tax fixture once N5 is answered, and a 0% versus rebate case that includes the Nebraska rule that only a rebate assigned to the dealer at sale lowers the taxable price.
6. **Amelia, at v1:** open the two pages in N9 if she wants Omaha and Lincoln wheel-tax defaults.
7. **Amelia, quarterly:** check Experian for a new tier quarter (F6); yearly, refresh the Nebraska city rates (N1).

## Deferred and open questions

Deferred, each with who decides:

- F1: the width of the conservative and generous bands is judgement; whether halfway to the adjacent tier is right. Amelia.
- F5: the 66-month cutoff between the 60- and 72-month Fed series. Amelia (or whoever builds v1, as a default).
- F6 and N1: where the dated settings table lives and how it is refreshed depends on Agent A's platform decision. Amelia, through Agent A's threads.
- L2: whether to revisit a curve-based residual suggestion once L6 and Agent C's depreciation price-basis thread are settled. Amelia.
- L4: whether the residual input accepts dollars as well as percent (needed only if used-car leases are in). Amelia.
- L5: the seven not-researched lease features; I recommended leaving six out and adding one "expected lease-end charges" input, all without research. Amelia decides whether any needs research first.
- N5: whether to send the Department of Revenue question; the interim defaults are judgement for manufacturer lease cash. Amelia.
- N6: reopen if v1 supports holding periods or lease terms that are not whole years (for example 39 months). Amelia.
- N8: the size of the "near a band edge" warning. Amelia or the v1 builder.
- N11: whether the generic tax-exemption checkbox goes in. Amelia.

Claims I did not check directly, with the check that would settle each:

- N6: that a car sold after a whole number of years earns a refund of close to zero; inferred from the statute wording quoted in `research/2026-12-02-verify-nebraska.md`, R8, not from a worked county example. Check: enter a purchase and a sale exactly N years later into the DMV's tax estimator, or read the Registration Manual's refund examples.
- F5: that the choice between the 60- and 72-month series matters little; based on three quarters of data in `research/2026-12-01-financing.md`, Finding 3. Check: compare the two FRED series over several years.
- L3: that captive promotional lease rates can sit far below the loan-derived default; judgement, not sourced. Check: a current captive lease offer disclaimer with its money factor.
- F6: that a quarterly refresh may need Amelia to open Experian herself; based on one 403 to the verify agent on 2026-12-02 after the research agent read the site on 2026-12-01. Check: the next refresh attempt.
- F1 and F5 illustrations (7.93%, 5.28%, 3.54%, 4.84 points): my arithmetic from the Q2 2026 table in the financing note, not re-read from Experian.
- N3: that no consolidated wheel-tax list exists; taken from the research notes' failed searches, not re-searched (the contract forbids web fetching here).

## For other groups

- Agent A (platform): the settings table needs "as of" fields for the Experian tier quarter, both G.19 values, the Nebraska city rate quarter and the statute tables' read dates (F5, F6, N1); experian.com refused an agent on 2026-12-02, so an automated Experian refresh is unlikely to work (`research/2026-12-02-verify-financing-leasing.md`, "Blocked or unread").
- Agent A (engine conventions and the v0 to-do): v0's lease tax function should take a tax mode and two taxability switches (N2, N5); the 0% versus rebate fixture on the to-do list should include Nebraska's rebate-at-sale rule (`research/2026-12-01-financing.md`, "Implications", 0% versus rebate item; `fixtures/fixtures.md`, Nebraska sales tax cases).
- Agent C (depreciation): L6's buyout comparison needs the price-basis decision; CFPB calls the residual a projected market value, a J.D. Power snippet says wholesale (`research/2026-12-02-verify-financing-leasing.md`, L1).
- Agent C (running costs): Nebraska's yearly $150 EV and $75 plug-in hybrid fees are already in the Nebraska yearly formula and fixtures, so running costs need not add them again (`fixtures/fixtures.md`, "Nebraska yearly motor vehicle tax and fee").

## Files written

- `/home/user/scree/_scratch/options-review/2026-12-05-b-money-tax.md` (this file) (moved to `research/`).
- No scratch files; the folder `/home/user/scree/_scratch/options-review/b-scratch/` was not created.
