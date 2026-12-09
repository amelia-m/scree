# Options review, group C: value and running costs

Agent C under task contract v1.0 (2026-12-05), car-shopping cairn.
Written 2026-12-05 by a Claude Code agent (Claude Opus 5.5).
Covers the README's "Depreciation" (11) and "Running costs" (5) open threads.
Every recommendation is Amelia's to accept or reject; nothing here decides anything.
Paths in Evidence are relative to `cairns/car-shopping/`.
"My arithmetic" marks figures I computed from numbers in the cited file (a one-off `python3 -I -c` run, no file kept).

## Summary

None of the 16 threads blocks the v0 cost engine: v0 takes `d1`, `d`, mileage, prices and maintenance rates as inputs, and the existing fixtures use made-up values.
What the threads decide is the v1 defaults table and the labels on it.
The decisions that matter most:

1. **Which price the depreciation defaults describe (Depreciation thread 1).**
   It drives the band, the haircut, the dealer-versus-private question and how MarketCheck or hand-entered listing prices are used.
   Recommendation: label the default curve as expected sale value near trade-in, because the BLS same-vehicle series (55.3% lost at five years) and AAA's trade-in figure (55.7% in 2025, 56.2% in 2026) agree within a point; treat asking prices (iSeeCars, AutoFinder, MarketCheck, hand-entered listings) as needing a user-set haircut.
2. **The slower / typical / faster band (Depreciation thread 3).**
   Recommendation, which departs from the research note's suggestion: typical = the BLS ages 1 to 5 fit (`d1` 0.230, `d` 0.125), slower = the midpoint the note proposed as typical (0.192, 0.096), faster = a symmetric step beyond BLS (0.268, 0.154, judgement).
   The research's suggested band would put the typical about ten points of price more optimistic than AAA's trade-in figure at five years (46% against 56%, my arithmetic).
3. **Maintenance default shape (Running costs thread 1).**
   Recommendation: AAA 2026 cents per mile by category as the base, plus Argonne's stated repair-by-age term from year 6, brought from 2019 dollars by one dated index ratio; no fleet "high" band.
   This needs one fact the files do not hold (an inflation ratio), and the engine function should take a per-year schedule so the default can change.
4. **Mileage adjustment default (Depreciation thread 7).**
   Recommendation: AAA 2026 (about 8.4 and 9.7 cents a mile around 15,000 miles a year); the difference from 2025 is under a cent a mile.
   Its linear form is an engine convention that no open thread names yet (see For other groups).
5. **Which blocked pages Amelia opens (Depreciation thread 10).**
   Recommendation: only the BLS Monthly Labor Review article, because the recommended typical curve rests on the BLS series and the article settles what its "age 0" row means; the others are not worth her time.

Counts: 16 threads covered; 2 recommended to close (Depreciation threads 8 and 11); 0 blocking v0.

## Threads

### Depreciation

#### D1. "Which price the defaults describe: trade-in, private-party sale or dealer asking price (sources differ by up to 20 points at five years largely because of this); and, if asking price, how large a reduction turns it into an expected sale value (no source found)."

This is two questions; split.

**D1a. Which price basis the defaults describe.**

- Options:
  (a) trade-in value (AAA's basis);
  (b) private-party sale value;
  (c) dealer asking price (iSeeCars, AutoFinder, MarketCheck listings);
  (d) a "how you will sell" selector, with one basis as default.
- Recommendation: (a) as the default label, worded "expected sale value, close to a trade-in offer", with private sale reachable through a user-set uplift later (see D9).
  Reasons: the resale line in the cost model is what Amelia receives, not what a dealer asks; the BLS series, the note's best source for the curve's shape, loses 55.3% over five years and AAA's trade-in basis loses 55.7% (2025) and 56.2% (2026), so a BLS-based curve is already close to a trade-in figure; trade-in is also the conservative choice.
  That BLS's same-vehicle purchase prices behave like trade-in values is my inference from the agreement of the two figures, not something either source states.
- Evidence: `research/2026-12-01-depreciation.md`, Findings "Typical first-year and yearly depreciation, overall" (the conflict bullet: 41.8%, 35.2%, about 55%, 55.7%, 55.3%) and Implications item 4; `research/2026-12-02-verify-depreciation-running.md`, depreciation item 1 (56.2%, trade-in basis, five years and 75,000 miles); `research/2026-12-02-gap-research.md`, Question 2 (KBB's order: trade-in below private party below listing price).
- Blocks v0? No.
  The engine computes resale from `d1`, `d` and an optional haircut whatever the label; only the defaults table and its wording depend on this.
- Reversible? Yes (a label and a defaults table), but decide it before D3 and D9, which build on it.

**D1b. How large a reduction turns an asking-price curve into an expected sale value.**

- Options:
  (a) a fixed default haircut from a source (none found);
  (b) a user input with a labelled placeholder;
  (c) no haircut, with a warning that asking-based curves overstate resale;
  (d) more research (see D9b).
- Recommendation: (b), applied only when the curve comes from asking prices (MarketCheck listings, hand-entered listing prices from plan option 2, iSeeCars segment figures).
  The placeholder value is judgement; the only figures seen are snippet-only and unverified (Edmunds, one 2025 Kia Soul: trade-in about 7% below dealer retail; Autotrader: listings "15% or 20%" above trade-in), so the help text should say so.
  A cheap check, if Amelia wants one: save an Edmunds appraisal page for a car she is considering, which shows trade-in, private-party and dealer retail for the same car.
- Evidence: `research/2026-12-02-gap-research.md`, Question 2, "Trade-in to private-party gap: not found from a primary source" and Blocked or unread (the Edmunds and Autotrader lines); `research/2026-12-01-depreciation.md`, Implications item 4 and Deferred and open questions (the haircut bullet and its 2026-12-02 follow-up).
- Blocks v0? No.
  v0 needs only a haircut parameter defaulting to zero; the value is v1 data.
- Reversible? Yes.

#### D2. "Whether the curve gets a third parameter, a slower rate after a break age, for 7 to 10 year holding periods."

- Options:
  (a) two parameters only, with a warning past about year 7;
  (b) an optional third parameter `d_late` from a break age (say 7);
  (c) a floor on value;
  (d) cap the holding period.
- Recommendation: (a) for v0 and v1, with the warning; design the depreciation function so an optional `d_late` and break age can be added without changing existing calls (defaulting to `d_late = d`).
  Revisit at v3, when the 7 and 10 year holding-period curves are built.
  The size of the error is known from data in hand: the two-parameter BLS ages 1 to 11 fit misses by 1.7 points RMSE and underpredicts ages 10 and 11 by 0.7 and 2.2 points, small against the band in D3.
  This is judgement on priority; the evidence says a third parameter fits better past year 6, not that it matters enough to build now.
- Evidence: `research/2026-12-01-depreciation.md`, Findings "Does a first-drop-then-constant-rate curve fit" (the fit table and the bullet on ages 6 to 11) and Implications item 1.
- Blocks v0? No.
  v0 fixtures (`dep_curve_new`, `dep_fit_exact_points`) are two-parameter.
- Reversible? Yes, if the function signature leaves room for the optional parameter; harder if fitted values from two-parameter fits are stored and later need refitting (they would not be, given MarketCheck's no-caching terms).

#### D3. "Which slower / typical / faster band to adopt for the overall default."

- Options:
  (a) the research note's suggestion: slower = AutoFinder fit (0.154, 0.067), typical = midpoint (0.192, 0.096), faster = BLS ages 1 to 5 fit (0.230, 0.125);
  (b) typical = BLS fit, slower = the midpoint, faster = a step beyond BLS;
  (c) a band around the Experian/KBB rule of thumb (0.161, 0.146).
- Recommendation: (b), if D1a lands on the trade-in or sale-value basis; (a) only if Amelia wants the defaults to describe asking prices.
  Five-year losses by my arithmetic from the fitted values: AutoFinder 35.9%, midpoint 46.0%, BLS 54.9%, symmetric step (0.268, 0.154) 62.5%.
  Reasons: AutoFinder measures dealer asking prices against base MSRP without options or destination, which the note says overstates retention, so it is not a fair bound on a sale-value basis; BLS and AAA agree near 55% to 56%, so the typical should sit there.
  The faster bound has no overall source and is judgement; it lands near KBB's "about 60%" (secondary, and the same page also says "about 55%").
- Evidence: `research/2026-12-01-depreciation.md`, Findings curve-fit table, the AutoFinder bullet ("overstates retention"), the KBB bullet, and Implications item 2 (the suggestion, marked "for Amelia to set").
- Blocks v0? No; v0 tests use explicit values.
- Reversible? Yes (three rows in the defaults table).
- Depends on: D1a first.
  If Amelia opens the BLS article (D10) and "age 0" turns out not to mean the first year of ownership, the BLS fit and this band need redoing.

#### D4. "How to fill sedan and luxury segment defaults (no single-source percentage found)."

- Options:
  (a) convert AAA's dollar figures with a user price;
  (b) AutoFinder's three-year body-style ratios;
  (c) a further look at the two unopened iSeeCars resale pages (sedans, luxury);
  (d) leave both to the overall curve with a note.
- Recommendation: (d) for v1, with the note pointing to semi-automated hand entry (plan option 2) as the better route for a specific model.
  Reasons: AAA's brochure gives no category prices, so (a) needs an assumed price and becomes circular; AutoFinder is asking-price against base MSRP at one age; and within these segments the spread between models is wide (iSeeCars sedans: Civic 22.9%, Corolla 27.6%, Accord 30.5%; luxury runs from Lexus RC 26.6% to Range Rover 61.7%), so a segment average would mislead more than the overall curve does.
  (c) is cheap if Amelia wants it later: one agent reading two public pages.
  The choice of (d) is judgement.
- Evidence: `research/2026-12-01-depreciation.md`, Findings "Depreciation by segment" (sedan and luxury bullets, AAA "gives no category prices", AutoFinder bullet), Implications item 3, and Blocked or unread (the two iSeeCars URLs).
- Blocks v0? No.
- Reversible? Yes.

#### D5. "How often to refresh the defaults table (AAA publishes each September; iSeeCars data runs March to February)."

- Options: yearly by hand; twice a year (after AAA and after iSeeCars); only when Amelia is shopping.
- Recommendation: once a year by hand, in the autumn after AAA's September release, picking up whatever iSeeCars has published by then; every row carries its source, data period and price basis so a stale row shows its age.
  Since the app's main user is Amelia shopping occasionally, "refresh before a real shopping round" is a sensible override; the cadence is judgement.
- Evidence: `research/2026-12-01-depreciation.md`, Findings "Published sources usable for a cited defaults table" (AAA yearly, iSeeCars repeated yearly) and Implications item 9 (source per value); `research/2026-12-02-platform-memo.md`, Recommendation (a dated settings table for slow-moving values).
- Blocks v0? No.
- Reversible? Yes.

#### D6. "Whether depreciation is shown in nominal or inflation-adjusted terms."

- Options: nominal; real (inflation-adjusted); nominal with an optional real view.
- Recommendation: nominal in the engine and the default display.
  Reasons: loan payments, interest and the opportunity cost of cash are all nominal, and mixing bases in one total would be wrong; the resale cheque is a nominal amount.
  One wrinkle to record in the defaults table: iSeeCars inflation-adjusts MSRP, which raises its measured loss, so segment rows derived from it lean slightly fast in nominal terms.
  A real view could come later with an inflation input; that is judgement and not needed for v1.
- Evidence: `research/2026-12-01-depreciation.md`, Findings (iSeeCars bullet, "MSRPs inflation-adjusted to 2026 dollars"; the conflict bullet, "inflation adjustment of MSRP raises the measured loss") and Deferred and open questions (inflation bullet, "opportunity cost uses nominal rates").
- Blocks v0? No; v0 is nominal by construction (all fixtures are plain dollar amounts).
- Reversible? Yes.

#### D7. "Mileage adjustment default: AAA 2025 (about 7.6 and 8.8 cents per mile) or AAA 2026 (about 8.4 and 9.7); AAA says 2026 is not directly comparable with 2025."

- Options: AAA 2025; AAA 2026; a user input with no default.
- Recommendation: AAA 2026 (8.38 cents a mile below and 9.68 above 15,000 miles a year, weighted average), editable, with 15,000 miles a year stated as the reference.
  AAA's comparability warning is about folding EVs and hybrids into the categories, which matters for comparing totals across years, not for choosing the newer figure; and the gap between the years is under a cent a mile (about $40 a year at 5,000 miles off the reference, my arithmetic).
  Note in the help text that the figure is an average over five years for new cars around $39,000; scaling it by price for cheaper or used cars is a possible refinement (judgement, no source).
- Evidence: `research/2026-12-02-verify-depreciation-running.md`, depreciation item 2 (the $419 and $484 rows and the per-mile arithmetic) and item 1 (the comparability sentence and its reason); `research/2026-12-01-depreciation.md`, Implications item 5 (linear form, reference mileage) and Findings "How mileage and condition shift value" (AutoFinder "slope, not a trapdoor").
- Blocks v0? No for the value.
  The linear cents-per-mile form is needed when the depreciation function's mileage term is written; it is not an open thread in any group (see For other groups).
- Reversible? Yes.

#### D8. "Segment defaults from AAA's 2025 nine categories (hybrid and EV separate) or its 2026 seven."

- Options: AAA 2025 nine; AAA 2026 seven; neither, using iSeeCars percentages for the segment table.
- Recommendation: close this thread in favour of iSeeCars 2026 percentages for the segments it covers (hybrid, EV, SUV and SUV sizes, truck), as the research note proposes, with sedan and luxury handled by D4.
  AAA's segment figures are dollars per year with no category prices, so they cannot become `d1` and `d` without an assumed price; they are useful only as a dollar cross-check, where the 2026 table is the current one.
- Evidence: `research/2026-12-01-depreciation.md`, Findings "Depreciation by segment" (AAA bullet: "gives no category prices, so these cannot be turned into percentages from this source") and Implications item 3; `research/2026-12-02-verify-depreciation-running.md`, depreciation item 2 and running-costs item 8 (2026 categories).
- Blocks v0? No.
- Reversible? Yes.
- Depends on: D4.
  If Amelia picks D4 option (a), this thread reopens and 2026 is the recommended year.

#### D9. "Whether to apply a dealer-versus-private price adjustment (Biglaiser and others, Pennsylvania 2007 to 2014: dealer prices up to about 30% above private at age 6) or leave it as a user input; and whether to research the trade-in gap further."

Two questions; split.

**D9a. Dealer-versus-private adjustment.**

- Options: a default adjustment from Biglaiser and others by age; a user input with no default; ignore.
- Recommendation: a user input defaulting to zero, tied to the seller type (dealer or private) that the README already lists as a used-car input, with Biglaiser cited in the help text as an order of magnitude.
  Reasons: the study is 2007 to 2014 in one state, uses transaction prices, peaks at a dollar figure on a roughly $12,000 car, and its authors attribute part of the premium to dealers selling better cars, so it is not a clean markup to apply to a specific car.
  Judgement on how much weight that evidence bears.
- Evidence: `research/2026-12-02-gap-research.md`, Question 2 (Biglaiser bullets, especially "Limits") and Deferred and open questions item 3; README "Purchase and fees" (seller type).
- Blocks v0? No.
- Reversible? Yes.

**D9b. Research the trade-in gap further.**

- Options: further research (Cox Automotive or J.D. Power reports); Amelia saves an Edmunds page; stop.
- Recommendation: stop for now; if a number is wanted, the Edmunds page Amelia saves for D1b doubles as the check.
  Agents were refused by the provider pages that hold these numbers, so further agent research is unlikely to succeed.
- Evidence: `research/2026-12-02-gap-research.md`, Blocked or unread (Edmunds 403, Autotrader unavailable) and Deferred and open questions item 4.
- Blocks v0? No.
- Reversible? Yes.

#### D10. "Whether Amelia opens or saves pages that refused agents: the BLS Monthly Labor Review article on auto depreciation, Kelley Blue Book's EV and condition pages, and forcar.org."

- Options: open all; open some; open none.
- Recommendation: open only the BLS article ("A consumption measure for automobiles", Monthly Labor Review 2024), and save it into the research folder.
  It settles what the chart's "age 0" row means, which the recommended typical curve (D3) rests on, and describes the non-parametric method relevant to D2.
  Skip forcar.org: AAA's dollar mileage adjustment replaces its rule of thumb, as the verify file suggests.
  Skip KBB's condition page: condition stays a user adjustment defaulting to zero, and the grade names alone change nothing.
  KBB's EV page (a claimed 35% to 40% first-year drop) is optional; the EV band is already flagged as wide and moving.
- Evidence: `research/2026-12-02-verify-depreciation-running.md`, depreciation items 3, 5, 6 and 8, and "Still unverified"; `research/2026-12-01-depreciation.md`, Implications items 6 and 7.
- Blocks v0? No; v0 can proceed without any of them.
- Reversible? Yes.

#### D11. "Whether to research Storchmann (2004) and the BEA's auto depreciation profile further, for the third-parameter question."

- Options: research both; research one; close.
- Recommendation: close.
  BEA's profile is a cohort profile that includes retirements, which makes it more convex than one car's resale curve, so it does not answer the single-car question; Storchmann is behind a subscription and, per a snippet only, about OECD countries.
  The BLS age data to 11 years already in hand is enough to size a third parameter if D2 is ever revisited.
- Evidence: `research/2026-12-02-verify-depreciation-running.md`, depreciation item 9 (BEA Table B and the cohort note; Storchmann restricted to subscribers); `research/2026-12-01-depreciation.md`, Findings curve-fit table (BLS ages 1 to 11 row).
- Blocks v0? No.
- Reversible? Yes; reopen if D2 moves to a three-parameter curve and more evidence is wanted.
- Depends on: D2.

### Running costs

#### R1. "Maintenance default: the Argonne model (2019 dollars; which inflation index, and its stated or fitted coefficients, which differ), AAA 2026's 11.7 cents a mile with an age multiplier, or a user input; and whether the higher fleet cost curve is shown as a "high" band."

Four questions in one; answered in turn.

- Options for the default shape:
  (a) Argonne in full (maintenance schedule per mile plus the age-and-MSRP repair formula, inflated from 2019 dollars);
  (b) AAA 2026 cents per mile with an age multiplier;
  (c) a hybrid: AAA 2026 by category as the base, plus Argonne's repair term for later years;
  (d) user input only.
- Recommendation: (c).
  AAA 2026 gives a current, per-category base (11.10 to 12.16 cents a mile, 11.73 weighted) for the first five years, which already includes an extended warranty and wear repairs; from year 6 add Argonne's repair term (Eq. 3.13 with `a_i` rising 0.00333 a year), which supplies the age rise that AAA lacks.
  Adding Argonne's term only from year 6 is my way to avoid counting years 3 to 5 twice (AAA's warranty cost already covers them); that split is judgement.
  The engine function should take a per-year cents-per-mile schedule so any of (a) to (d) can be dropped in later.
- Stated or fitted coefficients: the stated ones (0.0167 in year 5, then plus 0.00333 a year), as printed in the model; the gap research proposes a fixture that fails if the fitted 0.0187 or 0.0303 are used.
- Inflation index: the files do not name one or hold its values.
  The fact needed is one ratio, a price index for vehicle maintenance and repair (or overall CPI) for the latest year against 2019; Amelia or an agent can read two published index values and store the ratio in the settings table with its date.
  Which index is better is not in the files; I have not checked it.
- Fleet "high" band: do not show it; Argonne calls fleet costs "significantly higher" than consumer data, so it is an upper bound for fleets, not a plausible high case for a household car.
  If a high band is wanted, a labelled user multiplier is simpler (judgement).
- Evidence: `research/2026-12-02-gap-research.md`, Question 1 (Eq. 3.13 and Table 3.17 multipliers, the "Internal inconsistency" bullet, the fleet bullet), Deferred and open questions items 1 and 2, and For other parts (Part E fixture); `research/2026-12-02-verify-depreciation-running.md`, running-costs item 8 (2026 table by category); `research/2026-12-01-running-costs-data.md`, Findings 7 (AAA definition includes "a comprehensive extended warranty") and Implications (maintenance bullet).
- Blocks v0? No.
  The README's v0 list does not name maintenance, and its fixtures are on the "to do when v0 is built" list; v0 only needs the per-year schedule input.
- Reversible? Yes.

#### R2. "Which insurance figure to show as a hint (Nebraska average expenditure, Nebraska average premium, AAA national full coverage), or none."

- Options: NAIC Nebraska average expenditure ($1,108.40, 2024); NAIC Nebraska combined average premium ($1,345.35, 2024); AAA 2026 national full coverage ($2,098); several side by side; none.
- Recommendation: one hint, the NAIC Nebraska combined average premium, labelled "Nebraska, 2024, a car carrying liability, collision and comprehensive; your quote will differ", with insurance staying a required user entry as the README decides.
  Average expenditure spreads physical-damage premium over all insured cars, so it understates a car with full coverage; AAA's figure is national and for a specific driver profile.
  Showing one figure rather than three is judgement, chosen to keep the hint from looking like an estimate.
- Evidence: `research/2026-12-01-running-costs-data.md`, Findings 8 (definitions of the two NAIC measures; AAA's driver profile) and Implications (insurance bullet); README "Everything else" (insurance user entered).
- Blocks v0? No; insurance is a plain input.
- Reversible? Yes.

#### R3. "Public charging default: AAA's Nebraska all-public average ($0.367 per kWh) or a DC fast figure ($0.41 to $0.43 at peak); whether to show a home and public split by default; and how the price gets in (a dated hand-refreshed value needs no key)."

Three questions; answered in turn.

- Public price options: AAA Nebraska all-public average; the DOE records' DC fast figures; user entry only.
- Recommendation: AAA's $0.367 per kWh as the default, dated, with the DC fast range ($0.41 to $0.43 at peak in Omaha and Lincoln) in the help text for drivers who mostly fast-charge.
  AAA's figure is the only one that is a state average; the DC fast figures come from a handful of operator-reported records.
- Home and public split: show it by default, since the engine already supports it (fixture `fuel_ev_model3_home_public`).
  The default public share has no source; recommend Amelia sets it from her own expected charging (she is the main user), labelled as an assumption.
- How the price gets in: a dated value in the settings table, refreshed by hand.
  AAA's page has no API, no history and no CORS header; the DOE API needs a key and most Nebraska records carry no price.
- Evidence: `research/2026-12-02-gap-research.md`, Question 3 (AAA bullets, DOE records, "Answer") and Deferred and open questions items 5 and 6; `fixtures/fixtures.md`, "Fuel and energy" (`fuel_ev_model3_home_public`); `research/2026-12-01-running-costs-data.md`, Implications (electricity bullet: keep a separate public price).
- Blocks v0? No; v0 takes both prices and the share as inputs.
- Reversible? Yes.
- Depends on: the platform decision (group A) only for whether a build step could refresh it; the recommendation works on any platform.

#### R4. "Whether to add a Nebraska gas figure (AAA daily or the state energy office) alongside the EIA Midwest default, as a dated value or scraped at build time; and whether automated reading of AAA's pages is acceptable at all (no terms found, all rights reserved)."

Two questions; split.

**R4a. A Nebraska gas figure alongside EIA Midwest.**

- Options: none; AAA Nebraska daily as a dated value; DWEE (state energy office) weekly as a dated value; either scraped or parsed at build time.
- Recommendation: keep EIA Midwest as the default (Amelia's decision of 2026-12-02 stands) and add DWEE's weekly Nebraska state figure as a dated, hand-refreshed hint beside it, not a second default.
  DWEE is the state agency and primary; the hint matters because Nebraska ran above the Midwest figure on the dates read (EIA Midwest $3.187 for 2026-11-30; DWEE $3.50 for the week of 2026-11-27; AAA $3.3636 on 2026-12-02), about $70 to $125 a year at 12,000 miles and 30 MPG (my arithmetic; different dates, so indicative only).
  A gas price gap moves gas cars together, so it changes gas-versus-EV comparisons more than gas-versus-gas rankings.
  Parsing DWEE's PDFs at build time is possible later, but whether its file names stay stable is unverified.
- Evidence: `research/2026-12-02-gap-research.md`, Question 4 (AAA and DWEE bullets, machine readability) and Still unverified (DWEE file-name suffix); `research/2026-12-01-running-costs-data.md`, Findings 2 (EIA Midwest $3.187) and Deferred and open questions (gas price region, decided 2026-12-02).
- Blocks v0? No; gas price is an input.
- Reversible? Yes.

**R4b. Whether automated reading of AAA's pages is acceptable.**

- Options: scrape AAA at build time; read AAA by hand only; not use AAA.
- Recommendation: no automated reading of AAA; use AAA figures, if at all, as hand-copied dated values.
  No terms of use were found and the footer reserves all rights, so permission is not established; DWEE gives a primary alternative for the gas figure, and the charging figure (R3) is hand-refreshed anyway.
  This is judgement on an unsettled permission, chosen as the reversible side.
- Evidence: `research/2026-12-02-gap-research.md`, Question 4 ("Machine readability": robots.txt, footer, no terms) and Deferred and open questions item 8.
- Blocks v0? No.
- Reversible? Yes (it can be allowed later if AAA's terms turn out to permit it).

#### R5. "Whether tires stay inside maintenance, as AAA counts them, or get their own line."

- Options: inside maintenance; a separate line.
- Recommendation: keep tires inside maintenance, and say so in the line's label ("maintenance, repairs and tires").
  Both recommended sources count tires inside their per-mile figures (AAA: "one set of replacement tires"; Argonne's schedule: tires at 50,000-mile intervals), so a separate line would double-count unless the base rate were reduced by an amount no source gives.
  A separate line is a cosmetic change that can come later.
  Nebraska's one-time tire fee is a different item and belongs with fees (group B).
- Evidence: `research/2026-12-01-running-costs-data.md`, Findings 7 (AAA definition) and Deferred and open questions (tires bullet); `research/2026-12-02-gap-research.md`, Question 1 ("Maintenance, separate from repair": tires inside Table 3.16).
- Blocks v0? No.
- Reversible? Yes.

## Suggested next steps

In order:

1. **Amelia:** decide D1a (price basis) first, then D3 (band), since the band follows from the basis.
2. **Amelia:** open and save the BLS Monthly Labor Review article (D10) into `cairns/car-shopping/research/`; an agent then checks the "age 0" meaning and, if it differs, refits the BLS series and redoes the D3 band.
3. **Amelia:** decide the quick ones together, since each has a reversible default: D2 (two parameters plus a warning), D5 (yearly in autumn), D6 (nominal), D7 (AAA 2026), D8 and D11 (close), D9 (user input; stop researching), R2 (NAIC combined premium hint), R4 (DWEE hint; no AAA scraping), R5 (tires inside maintenance).
4. **Agent (group A's build):** when writing v0, give the depreciation function an optional haircut (default 0) and room for an optional late rate, and give the maintenance function a per-year cents-per-mile schedule; use the linear mileage form once Amelia confirms it.
5. **Amelia:** decide R1 (maintenance shape) and R3 (public charging price and her own default public share).
6. **Agent:** once R1 is decided, find the price index values for 2019 and the latest year, from a page Amelia can open, and add the ratio to the settings table with its date; add the Argonne stated-coefficient fixture the gap research proposes.
7. **Agent, at v1:** build the defaults table rows (overall band, iSeeCars segment rows, AAA 2026 mileage and maintenance rows, NAIC hint, AAA charging price), each with source, data period and price basis.
8. **Optional, Amelia:** save an Edmunds appraisal page for a car she is considering, to size the asking-to-sale haircut (D1b, D9b); optionally have an agent read the two iSeeCars sedan and luxury pages (D4).

## Deferred and open questions

Each is Amelia's to decide unless it says otherwise.

- **Mileage adjustment form.** Is the depreciation mileage adjustment linear in cents per mile against a 15,000-miles-a-year reference (the research note's suggestion), or something else? No open thread in any group names this; the fixtures note says a case can be added "once the form is chosen". Amelia decides; group A may want to add it to Engine conventions.
- **Default public charging share.** What share of EV charging is public by default? No source; Amelia sets it from her own expected use.
- **Inflation index for Argonne's 2019 dollars.** Which index (a vehicle maintenance and repair price index or overall CPI) brings Argonne's repair term to current dollars, and its two values? Not in the files and not checked by me. Amelia decides which index; an agent can then read the values from a page she can open or a public file.
- **Asking-to-sale haircut placeholder value.** What number goes in the D1b placeholder? No primary source; the snippet figures (about 7% for one Edmunds model, "15% or 20%" from Autotrader) are unverified. Amelia decides.
- **Whether to scale the mileage adjustment by price** for cars far from AAA's roughly $39,000 average (D7). Judgement, no source; Amelia decides, not needed for v1.
- **Faster depreciation bound.** The recommended faster bound (0.268, 0.154; 62.5% at five years, my arithmetic) is judgement with no overall source. Amelia decides whether to accept it, use KBB's "about 60%" target, or another value.

Deliberately left out of scope: nothing beyond the items above; I did not re-verify citations or fetch anything, per the contract.

Claims I did not check directly, with the check that would settle each:

- That BLS's same-vehicle purchase prices behave like trade-in values (D1a): inferred only from the BLS and AAA five-year losses agreeing within a point. Check: the BLS Monthly Labor Review article's method section (D10).
- That adding Argonne's repair term only from year 6 avoids double-counting with AAA's five-year average (R1): my reasoning from AAA's definition including an extended warranty; neither source says how they combine. Check: compare AAA 2026's five-year maintenance per category with Argonne's maintenance schedule plus repair term over years 1 to 5 for a similar car.
- That the Nebraska-over-Midwest gas gap is persistent (R4a): three figures from three sources on three nearby dates. Check: compare DWEE's monthly Nebraska series with EIA's Midwest monthly averages over a year or more.
- That iSeeCars segment rows lean slightly fast in nominal terms because of its inflation adjustment (D6): direction inferred from the research note's statement, size not computed. Check: recompute one iSeeCars segment's loss with nominal MSRP, which needs the study's underlying MSRP figures (not published on the page read).
- The five-year loss figures for the fitted bands (D3) and the dollar figures in D7 and R4a: my arithmetic from values in the cited files, run once with `python3 -I -c`, not kept as a script.

## For other groups

- **Group A (engine conventions):** the depreciation mileage adjustment's form (linear cents per mile against 15,000 miles a year) is not an open thread anywhere, but v0's depreciation function needs it; the "to do when v0 is built" item already waits on it.
- **Group A (engine conventions):** recommend the depreciation function take an optional haircut (default 0) and leave room for an optional late rate and break age, and the maintenance function a per-year cents-per-mile schedule (D1b, D2, R1).
- **Group A (platform):** every group C value recommended here is a dated, hand-refreshed settings-table row (AAA charging price, DWEE gas hint, NAIC hint, AAA mileage and maintenance rows, depreciation band); none needs a key, proxy or build step.
- **Group B (leasing):** "How lessors' residual values relate to the depreciation curve" interacts with D1a: residuals may be wholesale, which sits closer to the trade-in basis recommended here than to asking prices.
- **Group B (Nebraska):** Nebraska's one-time tire fee is separate from the tires inside maintenance (R5) and belongs with one-time fees.

## Files written

- `/home/user/scree/_scratch/options-review/2026-12-05-c-value-running.md` (this file) (moved to `research/`).
- No scratch files; the arithmetic was a one-off `python3 -I -c` command with no file written.
