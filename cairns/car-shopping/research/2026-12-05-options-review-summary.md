# Options review, 2026-12-05: summary and recommended next steps

Three agents (Claude Code, Claude Opus 5.5) reviewed the 58 open threads in the cairn README, one group each, under task contract v1.0 of 2026-12-05, working only from the repository's files.
Each recommends; nothing is decided.
Full reviews, one subsection per thread with options, recommendation, evidence, whether it blocks v0, and whether it is reversible:

- [Build path](2026-12-05-a-build-path.md): platform and accounts, engine conventions (17 threads).
- [Money and tax](2026-12-05-b-money-tax.md): financing, leasing, Nebraska (26 threads).
- [Value and running costs](2026-12-05-c-value-running.md): depreciation, running costs (16 threads).

How they were checked by the integrating session: every thread in the README is covered (17, 26, 16); no em dashes; two citations or figures per review re-opened or recomputed (platform memo section 6 and the README's v0 scope; the prime-tier band 7.93 / 6.15 / 5.28% from the financing note's Experian table and the IRS "acquired after" wording; the depreciation note's BLS fit and suggested midpoint, and the three bands' five-year losses of 54.9%, 46.0% and 62.5%).

## What blocks the v0 cost engine

Only five threads, all in the build path, and each has a ready default:

1. **Engine language: R.**
   The platform thread is two questions; only the language blocks v0, because v0 has no interface.
   R keeps both Shinylive and a regular Shiny app open, since they share engine and interface code; plain JavaScript would not.
   How the app is delivered and hosted waits for v1 and the three Shinylive checks.
2. **The four engine conventions the fixtures already assume:** monthly loan interest at APR/12 rounded to cents with the last payment absorbing rounding; used-car resale scaled to the price paid; log-linear least squares with price new known; gas price growth starting after year 1.

Groups B and C block nothing: v0's functions take rates, fees, residuals, curve parameters and maintenance rates as inputs.
They decide the v1 defaults, labels and settings-table contents.

## Recommended order of next steps

1. **Amelia:** say yes or no to "engine in R" and the four conventions.
   That is all v0 needs.
2. **Amelia:** decide how R runs for agents: allow an install of R in cloud sessions, or have agents write code and tests for her to run in Positron (this cloud session has no R on its PATH; checked with `which` only).
3. **An agent:** build v0 on a branch, in the build path review's order: `air.toml`, a fixture test harness reading `fixtures.json`, then loans, money factor and leases, Nebraska sales and yearly tax, depreciation curve and fit, fuel, totals and rate scenarios.
   v0 functions should also take the switches groups B and C asked for (lease tax mode and two taxability switches, a salvage reduction, an optional asking-to-sale haircut defaulting to 0, room for a late depreciation rate, and maintenance as a per-year schedule).
4. **Amelia, in one sitting, using the reviews' defaults:** the money-and-tax and value threads, starting with the ones that matter most:
   - which price the depreciation defaults describe (recommended: expected sale value near trade-in);
   - the depreciation band (recommended: typical = the BLS fit, which departs from the research note's suggestion);
   - how Experian tiers become conservative / typical / generous (recommended: halfway to the neighbouring tiers);
   - lease money factor from loan APR / 2400 by default;
   - the maintenance default (AAA 2026 base plus Argonne's age term from year 6).
   Sixteen threads are recommended for closing outright (build path 4, money and tax 10, value and running costs 2).
5. **Amelia, small errands that settle open facts:** open the BLS Monthly Labor Review article on auto depreciation (the recommended typical curve rests on it); send the Nebraska Department of Revenue the two lease-tax questions (an agent can draft the message).
6. **Amelia, when convenient:** the free MarketCheck account; an agent then runs the three endpoint checks.
7. **Before v1:** the three Shinylive checks, then the delivery and hosting decision on measured numbers.

## New open questions raised by the reviews

These are added to the README's open threads:

- The mileage adjustment's form (linear in cents per mile around 15,000 miles a year, or another form) is an engine convention no thread named.
- How R runs for agents (cloud install or Amelia runs the code), and whether v0 is plain sourced R files or a small package.
- Which inflation index brings Argonne's 2019 dollars to today.
- What number goes in the asking-to-sale haircut (only unchecked snippets seen: about 7% for one Edmunds model, "15% or 20%" from Autotrader).
- The default share of EV charging done in public.
