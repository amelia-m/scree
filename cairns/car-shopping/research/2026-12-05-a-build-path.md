# Options review, group A: build path

Agent A under task contract v1.0 (2026-12-05), car shopping cost comparer.
Written 2026-12-05 by a Claude Code agent (Claude Opus 5.5).
Covers the README's "Platform and accounts" (11 threads) and "Engine conventions" (5 threads plus the "To do when v0 is built" item): 17 in all.
Everything here is a recommendation; every thread stays Amelia's.
Paths in Evidence fields are relative to `cairns/car-shopping/` unless they start with `/`.

## Summary

The three to five decisions that matter most in this group:

1. **Split the platform thread, and decide only its first half now: write the engine in R.**
   The platform thread is really two questions, the engine's language and how the interface is delivered and hosted.
   v0 has no interface (README, "Proposed build phases" item 1), so only the language blocks v0.
   R keeps both Shinylive (static page) and regular Shiny open, because they share the engine and interface code; plain JavaScript closes them (`research/2026-12-02-platform-memo.md`, section 6, last row and the paragraph after the table).
   The delivery question (Shinylive or regular Shiny) can wait for v1 and for the three cheap Shinylive checks.
2. **Adopt the fixtures' four engine conventions as v0 defaults**: monthly loan interest at APR/12 rounded to cents with the last payment absorbing rounding; used-car resale scaled to the price paid; log-linear least squares with price new known; gas price growth starting after year 1.
   All four are already pinned by the 32 fixtures (`fixtures/fixtures.md`, "Conventions"), so v0 can start against tests that exist today; all four are easy to change later.
3. **Keep every key-bound value in a dated settings table for now, and sign up for nothing new before v0.**
   The Fed rate from G.19 by hand (FRED forbids caching and sends no CORS header), gas and electricity prices from EIA by hand, Nebraska tables from statute (`research/2026-12-01-running-costs-data.md`, "Implications for the app"; `research/2026-12-02-platform-memo.md`, section 8).
   An EIA key, a scheduled GitHub Actions build and any proxy become v2 options, not prerequisites.
4. **Keep MarketCheck out of the public page's design until the free-tier check is done, and read its terms strictly when it is.**
   Its terms forbid any stored copy or "derivative database" and require the key to stay confidential (`research/2026-12-02-platform-memo.md`, section 2), so it can never shape v0 and should not shape the platform choice (same memo, Summary, last sentence).
5. **Turn the "To do when v0 is built" item into the v0 build plan** (below), splitting it into fixtures that can be written now and fixtures that wait on group B or C decisions.

Counts: 17 threads covered; 4 recommended to close now (Fed rate, Posit account, "Not researched", EPA cross-checks) and 1 recommended to move from the thread list into the v0 build plan (the to-do item); 5 block v0 (the engine-language half of Platform, and engine conventions 1 to 4), and each of those 5 has a ready default from the fixtures or the platform memo, so v0 is blocked only on Amelia saying yes to them.

## Threads

### Platform and accounts

#### 1. Platform

> **Platform.** Recommendation: a static web page (plain JavaScript, or R with Shiny compiled to run in the browser via Shinylive) so it can be hosted on GitHub Pages and land in the website's "fun" section.

This thread is two questions; split here.

**1a. Engine language (R or JavaScript).**

- Options:
  (a) R, tested with `testthat`, run natively in Positron;
  (b) plain JavaScript, tested with Node's built-in `node:test`;
  (c) both (engine in one, a port in the other).
- Recommendation: (a) R.
  The engine is arithmetic plus one curve fit; R is the language Amelia reviews and runs; the same R code serves Shinylive (option 2) and regular Shiny (option 3), so this choice keeps the hosting question open, which JavaScript would not.
  The fixtures are language-neutral JSON, so a later port stays possible.
- Evidence: `research/2026-12-02-platform-memo.md`, section 6 ("Language Amelia reviews most easily" and "Moves later" rows, and the paragraph after the table); section 5 (tests in each option); `fixtures/fixtures.md`, "For other parts", Part F line (JSON loads in testthat or a JavaScript runner).
  The claim that R is Amelia's working language comes from the contract's Context ("she works in R and Positron"), not from a research note.
- Blocks v0? Yes: the engine cannot be written until its language is chosen.
- Reversible? Partly: the fixtures make a port mechanical, but every line of the engine would be rewritten, so it is the one costly-to-reverse choice in this group.

**1b. Delivery and hosting (Shinylive static page, plain JavaScript page, or regular Shiny server).**

- Options:
  (a) Shinylive on GitHub Pages, with a dated settings table;
  (b) plain JavaScript on GitHub Pages (only if 1a goes to JavaScript);
  (c) regular Shiny on Posit Connect Cloud or shinyapps.io.
- Recommendation: (a) provisionally, confirmed or overturned by the three cheap checks (thread 6) before v1 starts.
  It is the memo's recommendation, it costs $0, needs no account, and the only feed that truly needs a server (MarketCheck) is not yet known to be usable on the free tier.
  Move to (c) only if a check fails, or if Amelia later wants MarketCheck automation in the public app.
- Evidence: `research/2026-12-02-platform-memo.md`, section 8 (recommendation and "What would change it"); section 7 (cost and blocker per option); Summary (MarketCheck "should not drive the platform choice now").
- Blocks v0? No: v0 has no interface (README, "Proposed build phases" item 1).
  It blocks v1.
- Reversible? Yes: options (a) and (c) share the engine and interface code (memo, section 6, "Moves later").

#### 2. MarketCheck free tier

> **MarketCheck free tier.** Whether the 500 free calls a month cover the listing-search and price-prediction endpoints is still unconfirmed in its documentation; only signing up would show it, and that is an account with a third party. [depreciation]

- Options: (a) carry out the decision already made (Amelia sets up a free account; agents then run the three endpoint checks on `TODO.md`); (b) drop MarketCheck and rely on hand entry and segment defaults.
- Recommendation: (a), as already decided 2026-12-02, but with no deadline tied to v0 or v1.
  The thread closes when the three checks on `TODO.md` have run; record which of active search, past-listings search and price prediction answered on a free key.
- Evidence: the thread's own note in the README ("Amelia, 2026-12-02: set up a free account and find out"), also listed among the decisions in the contract's Context; `/home/user/scree/TODO.md`, item "Set up a free MarketCheck account and find out what it covers"; `research/2026-12-02-verify-depreciation-running.md`, "Depreciation note, item 7" (still open after re-reading pricing and terms); `research/2026-12-01-depreciation.md`, "MarketCheck endpoints and the free tier".
- Blocks v0? No: the README says plan option 2 (hand entry) uses "the same fitting code as option 1" (README, "Automation plan", item 2), so v0 builds and tests the fit with no MarketCheck call.
- Reversible? Yes; a free account can be closed.

#### 3. EIA key

> **EIA key.** Register for one (free; visible if used in a static page), or keep gas and electricity prices in a dated settings table. [running costs]

- Options: (a) a dated settings table, refreshed by hand; (b) register a key and put it in the static page (visible to anyone); (c) register a key and keep it out of the page with a scheduled build (thread 7); (d) a server-side call (only with a regular Shiny app).
- Recommendation: (a) for v0 and v1.
  The default figure is weekly and the engine takes a price per gallon as an input anyway; a dated value labelled "EIA, Midwest (PADD 2) regular, week of ..." meets the gas-price decision without an account.
  Revisit (c) in v2 if the hand refresh becomes a chore.
  Option (b) is allowed by the terms read but lets anyone reuse the key against its throttles; not recommended.
  Rests partly on judgement (that a weekly hand refresh is acceptable for a personal tool).
- Evidence: `research/2026-12-01-running-costs-data.md`, finding 4 (key must be in the URL; no secrecy or caching clause) and "Implications for the app" ("EIA API in a static page" bullet); `research/2026-12-02-verify-depreciation-running.md`, "Running-costs note, item 3" (DEMO_KEY is no substitute); README, Decisions (gas price default is EIA weekly Midwest).
- Blocks v0? No: v0 takes the price as an input and the fixtures use made-up round prices (`fixtures/fixtures.md`, "Fuel and energy").
- Reversible? Yes.

#### 4. Fed rate

> **Fed rate.** Pull it through FRED on a server, with FRED's required notice, or hand-refresh a dated value from the Federal Reserve's G.19 release. [running costs]

- Options: (a) hand-refreshed dated value from the G.19 release page; (b) FRED API from a server with the notice; (c) the Fed's Data Download Program CSV.
- Recommendation: (a), and close the thread.
  The bank rates are sampled once a quarter (February, May, August, November), so a dated value loses little; FRED forbids "storing, caching, or archiving" and sends no CORS header, so (b) needs a server and a FRED account for a number that changes four times a year; (c) is being removed (preformatted packages on 2027-03-31, the page on 2027-07-01).
  Effectively settled by the evidence.
- Evidence: `research/2026-12-01-running-costs-data.md`, finding 5 (G.19 sampling, FRED terms, CORS, DDP removal) and "Implications for the app" ("Federal Reserve rate" bullet); `research/2026-12-02-platform-memo.md`, Summary and section 8 (first two supporting findings).
- Blocks v0? No: the engine takes three APRs as inputs (README, "Financing").
- Reversible? Yes.

#### 5. First load size

> Whether a first load of tens of megabytes (Shinylive) is acceptable for the website's "fun" section. [platform memo]

- Options: (a) accept it; (b) reject it, which means plain JavaScript; (c) decide after measuring a real cold load (thread 6).
- Recommendation: (c).
  The memo measured compressed file sizes (21.2 MB for shiny and bslib, 35.0 MB with ggplot2, 68.7 MB with plotly, plus about 12 MB for webR), not a page load, and cites one report of a load falling to 15 seconds; a measured number is cheap to get and is what Amelia would actually judge.
  A pointer for the decision: leaving out plotly halves the size, so choosing static ggplot2 charts is the cheapest lever.
  Whether the app lands in the "fun" section at all is described as "possibly ... later" in the contract's Context, so this is a v1 or later question; judgement.
- Evidence: `research/2026-12-02-platform-memo.md`, section 4 (size table, webR files, the 15-second report) and "Still unverified" (first-load time not measured).
- Blocks v0? No: it only bears on delivery (thread 1b).
- Reversible? Yes, until the interface is built; after that, moving off Shinylive means rewriting the interface.

#### 6. Three cheap Shinylive checks

> Whether an agent runs three cheap Shinylive checks in `_scratch` before the platform decision: a minimal export loading the needed packages, a cold-load timing, and one `download.file()` call each to EPA and vPIC. [platform memo]

- Options: (a) an agent runs them in a cloud session; (b) Amelia runs them locally in Positron from a script an agent writes; (c) skip them and decide on the memo alone.
- Recommendation: run them, by (b) by default, before v1 starts (not before v0).
  This cloud session has no R on its PATH (`which Rscript R` found nothing, 2026-12-05), so (a) would mean installing R and the shinylive package, which is an install that waits for Amelia's yes; and the cold-load timing needs a real browser's network panel, which is easiest on her machine.
  The two network calls are keyless and within the "limited calls to no-account APIs" allowance.
  Doing them before v1 rather than now keeps v0 moving; the engine is the same R either way.
- Evidence: `research/2026-12-02-platform-memo.md`, "Still unverified" (the first four bullets, each naming its check) and "Deferred and open questions" (the three checks); `/home/user/scree/TODO.md`, the keyless-API item (Amelia's allowance of limited no-account calls).
- Blocks v0? No.
  It blocks confirming thread 1b.
- Reversible? Yes; writes only to `_scratch`.

#### 7. Scheduled GitHub Actions refresh for EIA

> Whether to add a scheduled GitHub Actions build that refreshes EIA prices with the key as a repository secret (scheduled workflows stop after 60 days without activity in a public repository). [platform memo]

- Options: (a) not now, revisit in v2; (b) add it with v1; (c) never.
- Recommendation: (a).
  It needs an EIA key (thread 3), a public repository for free Actions and Pages (not checked whether Scree is public), and it silently stops after 60 quiet days, which is likely for a hobby app; the hand-refreshed dated value covers v0 and v1.
  If added later, the page must show the data's date so a stalled refresh is visible.
  Judgement on timing; the facts are sourced.
- Evidence: `research/2026-12-02-platform-memo.md`, section 4 ("Scheduled refresh without a server" paragraph) and "Still unverified" (whether the publishing repository is public).
- Blocks v0? No.
- Reversible? Yes.

#### 8. MarketCheck terms

> MarketCheck terms: whether a stored curve fitted from its results counts as a "derivative database" (section 5.1.4), and whether a public page may spend Amelia's quota through a proxy at all, on which host (another account). [platform memo]

This thread is two questions; split here.

**8a. Is a stored fitted curve a "derivative database"?**

- Options: (a) read strictly: never store fitted `d1`, `d` from MarketCheck data; refit from live calls each session; (b) read loosely: store fitted parameters as derived numbers.
- Recommendation: (a), the strict reading, and do not ask MarketCheck unless the free tier turns out to work and Amelia wants plan option 1.
  The text forbids building "an offline copy, mirror, derivative database, snapshot ... or historical archive of MarketCheck Data"; a table of curves fitted from its medians is close enough to that wording that relying on the loose reading is a risk for no v0 benefit.
  This is a reading of the terms, not legal advice; judgement.
- Evidence: `research/2026-12-02-platform-memo.md`, section 2 (sections 5.1.4, 7.1 and 7.2 quoted; "Read strictly, the fit has to be recomputed from live calls for each user session").
- Blocks v0? No.
- Reversible? Yes in the strict direction (starting strict and loosening later costs nothing; the reverse could mean deleting stored data).

**8b. May a public page spend Amelia's quota through a proxy, and on which host?**

- Options: (a) no public use: MarketCheck only ever runs for Amelia herself, for example in a local or private copy of the app; (b) a pass-through proxy (Cloudflare Worker or similar) behind the public page; (c) a regular Shiny server calling it directly.
- Recommendation: (a), and settle (b) or (c) only if the free-tier check succeeds and Amelia wants automation on the public page.
  A public page spends her 500 monthly calls on every visitor, at about 8 calls per car, and the terms forbid making the service or credentials available to third parties (5.1.1) while allowing display "to your own end users" (3.2); which of those a public proxy falls under is unsettled.
  Judgement, resting on the quoted terms.
- Evidence: `research/2026-12-02-platform-memo.md`, section 2 (last bullet, quota spent on visitors), "Still unverified" (the proxy and terms 3.2 versus 5.1.1 bullet), section 4 (Cloudflare Workers free plan).
- Blocks v0? No.
- Reversible? Yes.

Dependency: thread 8 waits on thread 2; there is nothing to decide until the free tier is known to cover the needed endpoints.

#### 9. Posit account

> Whether a Posit account (shinyapps.io or Connect Cloud) is acceptable if a regular Shiny app is chosen. [platform memo]

- Options: (a) close as moot if the static route (thread 1b option a) holds; (b) decide now in case.
- Recommendation: (a), close it now and reopen only if a Shinylive check fails or MarketCheck automation is wanted publicly.
  If it does reopen, the memo's evidence favours Connect Cloud over shinyapps.io (secret variables supported; Posit's recommended platform), with the caveat that its current free limits were not readable.
- Evidence: `research/2026-12-02-platform-memo.md`, section 4 ("Regular Shiny hosting") and section 8 ("What would change it").
- Blocks v0? No.
- Reversible? Yes.

#### 10. vPIC limits

> How to handle vPIC's conflicting limits (its FAQ says no daily limit, its About page mentions quotas): a client-side throttle or its standalone database. [verify depreciation and running]

- Options: (a) no special handling beyond one decode per user action; (b) a client-side throttle; (c) the standalone database.
- Recommendation: (a), which is in effect a throttle: decode a VIN only when the user asks, never in a loop, and treat a failed decode as "fill the car in by hand".
  A personal comparer decodes at most 4 VINs per comparison, far below the 1,000 to 2,000 transactions a minute the FAQ says the servers handle; the standalone database is a large download for no gain.
  Judgement, resting on the FAQ figure.
- Evidence: `research/2026-12-02-verify-depreciation-running.md`, "Running-costs note, item 5" (FAQ and About page quoted; conflict not reconciled); `research/2026-12-01-running-costs-data.md`, finding 6 (`DecodeVinValues`, blanks mean unknown).
- Blocks v0? No: VIN decode is a v2 lookup (README, "Proposed build phases" item 3).
- Reversible? Yes.

#### 11. Not researched

> Not researched, to research if wanted: self-hosted Shiny Server, other static and proxy hosts, and JavaScript chart libraries and their sizes. [platform memo]

- Options: (a) close (park) now, reopen on a named trigger; (b) research now.
- Recommendation: (a), close.
  JavaScript chart libraries matter only if thread 1a goes to JavaScript; self-hosted Shiny Server and other proxy hosts matter only if the static route fails or public MarketCheck use is wanted.
  Reopen triggers: thread 1a chooses JavaScript (research chart libraries); a Shinylive check fails, or thread 8b chooses a proxy or server (research hosts).
- Evidence: `research/2026-12-02-platform-memo.md`, "Deferred and open questions" (last two bullets) and section 8.
- Blocks v0? No.
- Reversible? Yes.

### Engine conventions

#### 12. Loan interest convention

> Loan interest: monthly at APR/12 rounded to cents, with the last payment absorbing rounding (the fixtures' assumption), or daily accrual like some lenders.

- Options: (a) monthly at APR/12, cents each month, last payment absorbs rounding; (b) daily simple-interest accrual on actual payment dates; (c) (a) by default with (b) as an option later.
- Recommendation: (a) for v0, and close (c) unless a real loan offer shows a gap worth modelling.
  The README's own payment formula is the monthly convention; daily accrual needs payment dates and day counts the app does not otherwise collect; the fixtures say the difference is "cents to dollars", small against the rate scenarios the app is built to compare.
  The "cents to dollars" size is the fixtures agent's statement, not measured; judgement.
- Evidence: README, "Financing (the scenario piece)" (payment formula); `fixtures/fixtures.md`, "Conventions" (loans bullet), "Loans" (three cases, including `loan_final_payment_rounding`), and "Deferred and open questions" (loan interest convention).
- Blocks v0? Yes: three fixtures pin the convention, and the loan functions are the first build step.
- Reversible? Yes: a second accrual method can be added behind an argument without changing the first.

#### 13. Used-car depreciation

> Used-car depreciation: scale the curve to the price actually paid (the fixtures' assumption), or take resale straight from the new-car curve.

- Options: (a) apply the curve's ratio `value_(a+h) / value_a` to the price paid; (b) read resale straight from the new-car curve at age `a + h`.
- Recommendation: (a).
  It is what the README already describes ("A used car starts partway down the curve") read as a shape, and it keeps a good or bad purchase price in the answer; (b) silently assumes the buyer paid exactly the curve's value, which the fixtures list as a caught mistake.
- Evidence: README, "Depreciation" (second bullet); `fixtures/fixtures.md`, `dep_curve_used_start` (resale $21,465.00 under (a); (b) gives $20,995.20 and is listed as a mistake) and "Deferred and open questions" (depreciation for a used car).
- Blocks v0? Yes: one fixture pins it.
- Reversible? Yes.

#### 14. Curve fitting method

> Curve fitting: log-linear least squares with price new known (the fixtures' assumption), non-linear least squares, or price new as a third fitted parameter when unknown.

- Options: (a) log-linear least squares, price new known; (b) non-linear least squares on prices; (c) price new fitted as a third parameter when unknown.
- Recommendation: (a) for v0; add (c) as a fallback branch later, when price new is missing; take (b) only if group C adopts a third "break age" curve parameter or an additive mileage adjustment, either of which breaks the linear form.
  Log-linear is a few lines, has no starting values to tune and is what the fixtures pin; for the hand-entry and segment paths price new is normally known (it is the purchase price or MSRP the user enters).
  The claim that the log form stays linear only if the mileage adjustment is multiplicative is the platform memo's inference, not checked against a source.
- Evidence: `fixtures/fixtures.md`, "Conventions" (fitting bullet), "Curve fit" (`dep_fit_exact_points`, `dep_fit_noisy_points`, which pins the method on noisy data) and "Deferred and open questions" (fitting method); `research/2026-12-02-platform-memo.md`, section 1 (last two paragraphs, linear in logs; `nls()` for non-linear variants) and "Still unverified" (last bullet); `research/2026-12-01-depreciation.md`, "Implications for the app" item 1 (third parameter optional past about 7 years).
- Blocks v0? Yes: two fixtures pin it, and the fit is in the README's v0 list.
- Reversible? Yes, but the noisy-points fixture would need new expected values if the method changed.

Dependency: depends on two group C threads (third curve parameter; mileage adjustment form); v0 can proceed on (a) and revisit when those are decided.

#### 15. Gas price growth timing

> Gas price growth: start after year 1 (the fixtures' assumption) or from the purchase date.

- Options: (a) year 1 at the base price, growth from year 2; (b) growth applied from the purchase date, so year 1 is already grown.
- Recommendation: (a).
  The base price is today's dated price (EIA weekly), and year 1 of ownership starts now, so growing it before year 1 double-counts; (a) also matches how the loan and depreciation years are counted.
  Judgement; no research note addresses it.
- Evidence: `fixtures/fixtures.md`, `fuel_gas_rising_price` ($6,370.96 under (a); (b) gives $6,562.09 and is listed as a caught mistake) and "Deferred and open questions" (gas price growth timing).
- Blocks v0? Yes: one fixture pins it.
- Reversible? Yes.

#### 16. EPA cross-checks in the fixtures

> Whether the fixtures keep the EPA cross-checks, whose published figures are dated 2026-12-02.

- Options: (a) keep them as they are; (b) drop them; (c) keep them and refresh the published figures when EPA changes.
- Recommendation: (a), and close the thread.
  The inputs are frozen in the fixture, so the cases stay valid whatever EPA publishes later; the dated published figures are only a cross-check within $25, and they also guard a real trap (EPA's `fuelCost08` for a plug-in hybrid is gas-only).
  Tests must never refetch EPA data; refresh (c) only if a model-year update is wanted for its own sake.
- Evidence: `fixtures/fixtures.md`, "Fuel and energy" (EPA cross-checks paragraph, the plug-in hybrid inference) and "Deferred and open questions" (last bullet).
- Blocks v0? No.
- Reversible? Yes.

#### 17. To do when v0 is built

> To do when v0 is built (not a decision): add fixtures for the cases outside this set, including a cash purchase with opportunity cost, a one-year holding period, 0% versus rebate, per-mile and per-month totals, break-even miles, the underwater check, insurance and maintenance lines, wheel tax and one-time fees, the mileage adjustment once its form is chosen, and Nebraska lease tax once the Department of Revenue questions are settled.

- Options: (a) write these fixtures as part of v0, in the build order below, split into "now" and "after a group B or C decision"; (b) leave them until after v0.
- Recommendation: (a), and move the item from the thread list into the v0 build plan (not a decision, so nothing for Amelia to close beyond agreeing to the plan).
  Two of them (cash purchase, one-year holding period) are in the README's own v0 test list, so v0 is not done without them.
  Can be written now: cash purchase with opportunity cost, one-year holding period, 0% versus rebate, per-mile and per-month totals, break-even miles, underwater check, insurance line (user input) and a maintenance line on a user-entered cents-per-mile figure.
  Waits on another group: mileage adjustment (group C, depreciation), maintenance default curve (group C, running costs), Nebraska lease tax and wheel tax and one-time fees (group B, Nebraska).
- Evidence: README, "Proposed build phases" item 1 (v0 test list); `fixtures/fixtures.md`, "Deferred and open questions" ("Not in this contract's list" and "Nebraska lease tax" bullets); `research/2026-12-01-financing.md`, finding 6 and "Implications for the app" (0% versus rebate compared at the opportunity-cost rate).
- Blocks v0? No: it is part of v0's work, not a precondition for starting it.
- Reversible? Yes.

## Proposed v0 scope and build order

Assumes Amelia agrees thread 1a (R) and threads 12 to 15 (the fixtures' conventions).
Where the README is silent, the layout below is judgement.

**What v0 contains** (README, "Proposed build phases" item 1, plus the to-do item):

- Pure R functions, no interface: loan (payment, schedule, balance at month, totals), lease (Regulation M payment, money factor and APR, total of payments), Nebraska sales tax (Form 6 lines), Nebraska yearly motor vehicle tax and fee, depreciation curve (new and used), curve fit, fuel (gas, EV, plug-in hybrid, city and highway mix, rising price), and the totals per car: per year, holding-period total, per month and per mile, with the breakdown the README lists.
- A dated settings table for Nebraska: the statute tables (60-3,187 age fractions and base tax, 60-3,190 fee, 60-3,191 alternative fuel fee, DMV registration and fund fees) and the city rates the fixtures use (Omaha, Lincoln), each row with source and date; the full city rate file and its refresh cadence are group B's.
- A dated settings table for the slow-moving defaults (G.19 rate, EIA Midwest gas, EIA Nebraska electricity), each value with source and date, read by the engine only as defaults that the caller can override.
- Tests: the 32 existing fixtures, plus the new fixtures the to-do item lists that need no other group's decision.

**Not in v0:** any interface, any network call, MarketCheck, VIN decode, EPA lookup, credit-tier tables (group B), segment depreciation defaults (group C), mileage adjustment (group C), Nebraska lease tax (group B).

**Build order:**

0. Housekeeping before the first R file, each its own local commit: add an `air.toml` (Scree has none, and the global rules say a repository with R code carries one); Scree's `.gitattributes` already has `* text=auto eol=lf`, which covers `.R` and `.json` (read 2026-12-05), so nothing to add there.
   Code lives in `cairns/car-shopping/` (the repo stays in Scree for now, per README Decisions), for example `R/` for the engine and `tests/testthat/` for tests; plain sourced files rather than a package, until v1 needs more (judgement).
1. **Fixture harness first.**
   A testthat helper that loads `fixtures/fixtures.json` with `jsonlite`, asserts that every input each case needs is present and exits with a named failure when one is not (the global rule "a measuring file checks what it names"), calls the engine function for the case's `formula_group`, and compares each expected output within its tolerance.
   For each case's `catches_mistakes` list, assert the engine's output is outside tolerance of the listed wrong value, which gives every group a negative test for free.
   Prove the harness can fail: run it once against a deliberately wrong stub and confirm it names the case and output (as the fixtures agent did for the Python checker).
2. **Loans** (`loan` group, 3 cases): payment, cent-rounded schedule with the final payment absorbing rounding, balance at month `k`, total interest; the 0% branch.
3. **Money factor and leases** (`mf_apr` 3 cases, `lease` 2, `lease_total_of_payments` 1): adjusted cap cost, depreciation and rent charges, base payment, tax on the base payment, Regulation M total of payments.
4. **Nebraska sales tax** (`ne_sales_tax`, 4 cases) and **yearly tax and fee** (`ne_yearly`, 6 cases), reading the settings table, not constants in code.
5. **Depreciation curve** (`dep_curve`, 2 cases) and **curve fit** (`dep_fit`, 2 cases), log-linear with price new known.
6. **Fuel** (`fuel`, 9 cases, including the three EPA cross-checks with their frozen inputs).
7. **Totals and the README's own v0 cases**, each with a new hand-checked fixture added to `fixtures.json` through `make_fixtures.py` (so the Python checker keeps covering them): a one-year holding period; a cash purchase with opportunity cost of the cash and of a down payment; 0% versus cash rebate at the opportunity-cost rate; per-month and per-mile totals; the underwater check (months where balance exceeds value); break-even miles between two cars; insurance as a user input and maintenance as a user-entered cents per mile.
8. **Rate scenarios**: run the totals at conservative, typical and generous APRs (and money factors) so the "ranking across scenarios" output exists in the engine before any interface; one fixture where two cars swap rank between scenarios.
9. Later, when groups B and C decide: mileage adjustment, maintenance default curve, Nebraska lease tax, wheel tax and one-time fees, each with a fixture added before its code.

**Fixtures v0 must pass:** all 32 in `fixtures/fixtures.json` (re-checked 2026-12-05 with `python3 -I make_fixtures.py check`: "32 cases checked, 0 failure(s)"; `git status` showed no change), plus the new step-7 and step-8 fixtures.

## Suggested next steps

1. **Amelia:** say yes or no to thread 1a (engine in R) and to the four fixture conventions (threads 12 to 15); with those, v0 can start.
2. **Amelia:** close threads 4 (Fed rate by hand from G.19), 9 (Posit account, moot for now), 11 (not researched, parked with triggers) and 16 (keep the EPA cross-checks), or say which to keep open; and agree to move thread 17 into the v0 build plan.
3. **An agent (after step 1):** build v0 in the order above on a new local branch, committing locally (Scree delegates pushing per its profile; any push still after a local review), starting with `air.toml` and the fixture harness.
   Needs R; this cloud session has none on PATH, so either Amelia allows an install of R here, or the agent writes code and tests for her to run in Positron.
4. **Amelia:** set up the free MarketCheck account when convenient (already on `TODO.md`); **an agent** then runs the three endpoint checks; only then revisit thread 8.
5. **Amelia (or an agent, if she allows an R install):** run the three Shinylive checks (thread 6) before v1 starts; then decide threads 1b and 5 on the measured numbers.
6. **Later (v2):** reconsider threads 3 and 7 (EIA key and scheduled build) and thread 10 (vPIC handling) when lookups are built.

## Deferred and open questions

Full wording; Amelia decides each.

- Whether the engine is written in R (recommended) or plain JavaScript (thread 1a).
- Whether the interface is delivered as a Shinylive static page on GitHub Pages (recommended provisionally), a plain JavaScript page, or a regular Shiny app on a Posit host; recommended to decide before v1, after the three Shinylive checks (thread 1b).
- Whether a first load of tens of megabytes is acceptable, to be judged on a measured cold load rather than on file sizes (thread 5).
- Who runs the three Shinylive checks: an agent after installing R and shinylive in a session (an install, which needs Amelia's yes), or Amelia in Positron from a script an agent writes (thread 6).
- Whether the v0 build agent may install R in a cloud session, or should write code and tests for Amelia to run locally (next steps, item 3).
- Whether v0 code lives as plain sourced R files under `cairns/car-shopping/R/` with `tests/testthat/`, or as a small R package from the start (judgement in "Proposed v0 scope and build order", step 0).
- Whether a scheduled GitHub Actions EIA refresh is added in v2, given the 60-day inactivity stop and the unchecked question of whether Scree is public (thread 7).
- If MarketCheck's free tier works: whether MarketCheck stays private to Amelia's own use or is exposed on a public page through a proxy or server, and on which host (thread 8b); and whether to keep the strict reading of "derivative database" (thread 8a).
- Whether to add daily-accrual loans later as an option (thread 12, recommended not unless a real offer shows a gap worth modelling).
- Whether to add price new as a third fitted parameter when it is unknown, and whether a group C decision (third curve parameter, additive mileage adjustment) moves the fit to non-linear least squares (thread 14).

Deferred by me:

- I did not estimate effort or timeline for the v0 build steps; whoever dispatches the build should size it in that task contract.
- I did not design the settings-table file format (columns, CSV versus JSON); that belongs to the v0 build contract.
- I did not check whether the Scree repository is public on GitHub.

## For other groups

- Group C (depreciation): the log-linear fit stays linear only if the mileage adjustment is multiplicative (a percentage per mile), not AAA's additive cents per mile; an additive form or a third "break age" parameter pushes the engine to non-linear least squares (`nls()`), and the noisy-points fixture's expected values would change (`research/2026-12-02-platform-memo.md`, section 1; `fixtures/fixtures.md`, `dep_fit_noisy_points`).
- Group C (depreciation): the used-car convention recommended here (scale to price paid) interacts with the price-basis thread: if defaults describe asking prices, the resale ratio is applied to a price paid that is itself near asking, which is consistent; a trade-in basis would need the same basis at both ends.
- Group C (running costs): v0 can carry maintenance as a user-entered cents per mile, so the maintenance default does not block v0.
- Group B (financing and leasing): the rate scenarios in v0 build step 8 take three APRs as inputs, so the tier mapping and Fed adder do not block v0; the Fed value itself is recommended as a hand-refreshed G.19 settings value (thread 4), which could share one quarterly refresh routine with the Experian tier table.
- Group B (Nebraska): fixtures for wheel tax, one-time title, lien and plate fees, lease tax and the mid-period credit-back wait on group B's threads; v0 leaves them out and adds a fixture before each when decided.
- Group B (Nebraska): the city rate refresh decides whether the settings table carries two cities (Omaha, Lincoln, as the fixtures do) or the Department of Revenue's whole rate file.

## Files written

- `/home/user/scree/_scratch/options-review/2026-12-05-a-build-path.md` (this file) (moved to `research/`).
- No scratch files; `/home/user/scree/_scratch/options-review/a-scratch/` was not created.

Claims I did not check directly, each with the check that would settle it:

- That R is absent from this cloud session: checked only with `which Rscript R` (no result) on 2026-12-05; R could be installed off PATH. Check: `ls /usr/lib/R /opt/R` or ask the environment.
- That the Scree repository is public (matters for free GitHub Pages and Actions): not checked; the platform memo also left it open. Check: the repository's GitHub settings page.
- That daily accrual differs from the monthly convention by "cents to dollars": the fixtures agent's statement, not measured. Check: compute one loan both ways.
- That the log-linear fit stays linear only with a multiplicative mileage term: the platform memo's inference, not checked against a source. Check: write out the model with an additive term.
- That Amelia works in R and Positron: from the contract's Context, not from a research note.
- Every research figure quoted above is as stated in the cited note; per the contract, none was re-verified, except the fixture check, which I re-ran.
