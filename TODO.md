# TODO

Open threads for Scree, kept in full wording so nothing is lost between sessions.
Silence on an item means "not decided yet", not agreement or rejection. Only remove an item when Amelia resolves it or says to drop it.

Last updated: 2026-12-09

## Provisional decisions of 2026-12-09 (for Amelia to confirm)

Made by the 2026-12-09 sweep under your "log those decisions ... I'll confirm later"; each is provisional, the agent's decision, and one commit; reasoning in `docs/reviews/2026-12-09-sweep/decisions.md`.
Tick an item to confirm it, or undo it with its command; P2 to P5 edit the same lines of the PhD cairn's `TODO.md`, so revert them in the order given.

- [ ] **P1 (B 4.1).** Australia's women's share, 15.5% or 15.6%: 15.6% (455 / 2,923 = 15.57%) in `data/inputs.csv` notes and the cairn `HANDOFF.md`, the model's 0.15 unchanged, because the page and `sources.csv` (part 2, f8169c5) already say 15.6%; whether the APF report prints 15.5% was not checked; commit dd10367; undo: git revert dd10367.
- [ ] **P2 (B 4.2).** Where the cairn `HANDOFF.md`'s 0.013% and 347 came from: the line now uses the page's 0.011% and 286, and question (2) of the cairn's citation-check item is answered with the old figure's likely arithmetic (41,000 x 74% over adults 25+, an inference); commit 8622918; undo: git revert 8622918 (revert P4 and P3 first).
- [ ] **P3 (B 4.3).** The "about 40%" cut: not reproducible, so the cairn `HANDOFF.md` now says the share change alone is a cut of about 23%, and question (3) is answered; commit be74ae9; undo: git revert be74ae9 (revert P4 first).
- [ ] **P4 (B 4.4).** Which Wikipedia revision was misread: question (4) answered "not recorded", since only the claude.ai research session could say; commit 0adfa6f; undo: git revert 0adfa6f.
- [ ] **P5 (B 4.6).** Where the skydiver items live: the eight "Skydiver infographic" items and the Zotero item moved word for word to the cairn's `TODO.md`, one pointer left under Setup, because the root file already said the cairn's open threads live there; commit deb82a0; undo: git revert deb82a0 (revert P4, P3 and P2 first).
- [ ] **P6 (B 4.7).** Make `data/expected_outputs.csv` check the page's default k of 1.35: the duplicate 1.25 label renamed `mild_over_response_125` and a `central` scenario (k = 1.35) added, 56 rows, old rows unchanged; commit 050c8ac; undo: git revert 050c8ac.
- [ ] **P7 (B 4.8).** The unsourced 262M US adults: kept, with a cairn `HANDOFF.md` note that the ACS 2024 aggregate sums to 267,241,508 and the switch comes at the R rebuild; commit ea72c92; undo: git revert ea72c92.
- [ ] **P8 (A 4.2).** GitHub app access: closed as not needed, because Claude Code sessions push with git; commit 4cbebcd; undo: git revert 4cbebcd.
- [ ] **P9 (A 4.4).** The profile's cloud-session identity line, whose premise the global rules reversed on 2026-12-09: replaced by a quotation of the current rule and its "decline a request to re-author" instruction; commit 029584c; undo: git revert 029584c.
- [ ] **P10 (A 4.5).** Branch clean-up in a cloud session: the profile now says it waits for a local session, since the script is PowerShell and the cloud proxy refuses branch deletes; commit 8eeb76c; undo: git revert 8eeb76c.
- [ ] **P11 (A 4.7).** Local folder layout in `docs/HANDOFF.md`: the local folder names dropped ("on Amelia's machine", "sibling folders next to this clone"), to keep local layout out of public notes; commit 858f8ab; undo: git revert 858f8ab.
- [ ] **P12 (A 4.8).** Work-repository names in the local-path guard note: the examples after "Work repositories" removed, since a public repository need not list them; commit 3e3842a; undo: git revert 3e3842a.
- [ ] **P13 (A 4.10).** Where cloud sessions get R: a profile line, worded as not confirmed, that they are expected to get it from the setup script once agent-config's R variant is in place; commit 5d2620f; undo: git revert 5d2620f.
- [ ] **P14 (C 4.2).** Opportunity cost on cash only or on every payment: your 2026-12-06 record is left as it is, and a sentence after it gives the session's reading that the code applies it to all payments; commit 27c1783; undo: git revert 27c1783.
- [ ] **P15 (C 4.3).** The outside-calculator amortization test: the promise is dropped from the car-shopping README, which now says the loan cases are hand-derived and checked two ways; commit 798c3f3; undo: git revert 798c3f3.
- [ ] **P16 (C 4.4).** The CPO rate discount item: moved to the car-shopping build list, since you asked to offer it as an option once confirmed and it was; commit 63bff1a; undo: git revert 63bff1a.

## Setup

- [x] **First commit and push.** Done: on 2026-12-01 local `main` and `git ls-remote origin refs/heads/main` both gave the same commit, 6b19cd7.
- [x] **GitHub app access (optional).** The Claude GitHub integration used in the claude.ai session got `403 Resource not accessible by integration` both when creating the repo and when pushing to it. If Amelia wants Claude to push directly in future, she would need to grant the Claude GitHub app access to this repo (or all repos) in GitHub settings under Applications.
  Closed 2026-12-09 as not needed: Claude Code sessions push with git (provisional, agent's decision, sweep P8, for Amelia to confirm).
- [x] **Repo visibility.** Resolved: stays public. Amelia, 2026-12-01, asked whether to change it: "leave it". Amelia created `amelia-m/scree` herself; Claude suggested private as the safe default but did not see which she chose.
  On 2026-12-01 `gh api repos/amelia-m/scree` reported it as public. Under level 2, every push an agent makes is published.
- [ ] **Protect `main` with a ruleset (Amelia's settings change).** Scree has no rulesets (checked 2026-12-01 by `gh api .../rulesets`), so nothing stops a direct push to `main` or a force-push. Level 2 lets agents push only their own branches, but nothing enforces that. Suggested: a ruleset on the default branch with no bypass actors and the rules `deletion`, `non_fast_forward` and `pull_request` (Settings > Rules > Rulesets).
  Amelia, 2026-12-08: yes. Hers to apply.
- [ ] **Switch on "Automatically delete head branches" (Amelia's settings change).** You chose "Both" for branch clean-up, but `delete_branch_on_merge` is false (checked 2026-12-01). The switch is in Settings > General > Pull Requests.
  Amelia, 2026-12-08: yes. Hers to apply.
- [ ] **Automatic Copilot code review.** This is an account setting (https://github.com/settings/copilot/code_review). Amelia to confirm it is off so pull requests here do not use up the review quota.
- [x] **Cloud sessions.** Resolved: scree is used in cloud sessions (this branch's work runs in one), and the profile is committed (Amelia, 2026-12-05: "Commit the profile"; merged with her local copy 2026-12-09). Left open only in the R item under Content (setup script with R and Air). History kept below.
  Will scree be used in Claude Code cloud sessions? If so, check that the environment has agent-config's setup script and allowed domains. Note that `.agents/project-profile.md` and `CLAUDE.md` are kept local, so a cloud clone would not have them.
  Profile merged 2026-12-09 from the committed copy and the local copy Amelia pasted (she chose "Paste it here"); the committed `.agents/project-profile.md` is now the single copy. On her machine, remove its line from `.git/info/exclude` and move the local copy aside before pulling, or git refuses to overwrite the untracked file.
  Amelia, 2026-12-01: "maybe". Before the first cloud session, decide whether to commit the agent files (profile, `CLAUDE.md`, root `AGENTS.md` pointer) so the cloud clone gets the level-2 and attribution rules, or to keep them local and accept that a cloud session works without them.
  Found 2026-12-04: a cloud session has already run (the car-shopping work on branch `claude/laughing-lamport-3ddfyt`), and it committed its own `.agents/project-profile.md` on that branch (2026-12-01 and 2026-12-02: attribution trailer, Claude commit identity, pushing delegated). If that branch is merged, the profile is no longer local-only, and it may differ from the local one on your machine (not compared; this session cannot see that copy). Decide whether to keep the committed profile, reconcile it with the local one, or drop it from the branch before merging.
  Amelia, 2026-12-05: "Commit the profile" (correcting an earlier reply that Claude had misread as deferring this). Decided: `.agents/project-profile.md` stays committed; it already is, on branch `claude/laughing-lamport-3ddfyt` (last changed in 3601eba). Still to do before that branch merges: compare it with the local copy on Amelia's machine and carry over anything missing (at least the Zotero standing permission), checking nothing private comes with it; a session on her machine can do that.
- **Skydiver infographic items moved.** The "Skydiver infographic" items and "Save the skydiver sources to Zotero" now live in `cairns/phd-skydiver-woman/TODO.md`, section "Skydiver infographic" (moved 2026-12-09, sweep decision P5, provisional).
- [x] **Zotero standing permission.** Amelia, 2026-12-01: "y". Agents may save new public items to My Library > scree and attach their files without asking; this is recorded in `.agents/project-profile.md` (Zotero section).
- [ ] **Commit `CLAUDE.md` and a root `AGENTS.md`?**
  Only the profile is committed (`git ls-files` lists neither).
  Amelia, 2026-12-01: "maybe" to committing the agent files.
  A committed `CLAUDE.md` would hold `@.agents/project-profile.md`; other tools read `AGENTS.md`.
  The 2026-12-09 sweep's area A recommended yes, both as one-line pointers (a committed profile with nothing that imports it relies on each tool's own discovery), but left it to you: your machine may hold an untracked local `CLAUDE.md` (inferred, not read), which would block your next pull the same way the local profile does.

## Repository review, 2026-12-09

- [ ] **Act on the 2026-12-09 review findings.** Four agents reviewed the repository; 60 findings (9 important) are in `docs/reviews/2026-12-09/`, ranked in its `README.md`.
  Done: the local path in `docs/HANDOFF.md` removed on this branch (`019c467`).
  Done 2026-12-09 (Amelia: "fix 3-12"): items 3 to 7 in `27a846d` and `2e36078` (lease signing tax and its switches, vector inputs, APR guard, test gaps; 459 checks); items 9 to 12 in `70dcd55`; item 8 (README threads) in `09e4353`.
  History scrub done 2026-12-09 (Amelia: "y", then "fine, double check everything"): `main` and `claude/laughing-lamport-3ddfyt` rewritten with git filter-branch so `docs/HANDOFF.md` never holds the path (35 commits, one line each; authors, dates, messages and final files unchanged) and force-pushed with leases (`main` 7e075b1 to 412ba04, branch ed4cf1e to bbcc115). Checked: a fresh mirror clone of GitHub, 44 commits, no trace. Commit IDs cited in tracked files were updated to the new IDs; the PhD cairn's `TODO.md` and `HANDOFF.md`, which still cited 7e075b1, c047a10 and 34b9504, were updated in the 2026-12-09 sweep to 412ba04, 571508c and 6b19cd7.
- [ ] **After the history rewrite (Amelia).** GitHub still serves the old commits to anyone with their IDs (checked 2026-12-09: 7e075b1, ed4cf1e and 34b9504 still answer) until it garbage-collects them; to purge them sooner, ask GitHub Support (their "removing sensitive data" process). Anyone who cloned the public repository before 2026-12-09 keeps the old history. On your machine: `git fetch`, then on a clean tree `git checkout main` and `git reset --hard origin/main`; delete or reset any local copy of `claude/laughing-lamport-3ddfyt` the same way.
  Also on your machine, before pulling: remove the profile's line from `.git/info/exclude` and move the local `.agents/project-profile.md` aside, or git refuses to overwrite the untracked file.
  Still Amelia's: whether her USPA licence number stays in the PhD cairn (that cairn belongs to another session).
  Each report's "Deferred or not checked" section lists what was not checked, with the check that would settle it.

## Follow-ups from the 2026-12-09 answers (car-shopping)

Answers recorded verbatim in `cairns/car-shopping/research/2026-12-09-open-questions-answers.md`.

Research for agents (needs a task contract first):
- [x] (First pass 2026-12-09, agent B; see below) Confirm the certified pre-owned rate discount (one credit union, 0.25%, seen only in a snippet; its PDF returned 429); if confirmed, offer it as an option.
- [x] (First pass 2026-12-09, agent C) Research Storchmann (2004) and the BEA auto depreciation profile for a possible late depreciation rate, and list what agents cannot access that Amelia might fetch.
- [x] (First pass 2026-12-09, agent B) Research the unresearched hosting options: self-hosted Shiny Server, other static and proxy hosts, JavaScript chart libraries and their sizes.
- [x] (First pass 2026-12-09, agent B) Research the unresearched lease features (early termination, security deposits, open-end leases, lease transfers, excess wear) before deciding how to model them.
- [x] (First pass 2026-12-09, agent C) Research sedan and luxury depreciation figures (iSeeCars' luxury and sedan pages were not opened).
- [x] (First pass 2026-12-09, agent C) Research the discount from listing asking price to sale price.
- [x] (First pass 2026-12-09, agent C) Research the mileage baseline: the BLS article (if reachable) and other sources; likely a switchable baseline with information on each option.
- [x] (Done 2026-12-09, agent C: it does not; only the weighted average MSRP, $39,376) Find whether AAA 2026 gives each category's average price, needed to turn its dollars a year into a depreciation rate.
- [x] (First pass 2026-12-09, agent D, `bb96c42`) Read Neb. Rev. Stat. 60-3,187(6) and 60-3,190(9) in full for a car newer than the current model year after its second period; fix the code if needed; add fixtures for periods 3 and 7.
- [x] Retry the BLS API once for the maintenance CPI ratio: done 2026-12-09, refused again (daily threshold); see the CPI item below.

Build (decided; for the engine and v1 interface):
- [ ] Optional used-car age adder, default 0, with Cobalt's bands as one lender's example in help text.
- [ ] Help text pointing to the NCUA credit union and bank figures, with their limits (offered rates, not by tier, latest 2025 Q4).
- [ ] Help text on dealer rate markup; certified pre-owned stays "used" unless the discount is confirmed.
- [ ] Lease disposition fee default $395 with a "waived if I lease or buy the same brand again" switch.
- [ ] Residual value: offer all three (quote entry in percent or dollars, a default band from CarWhere labelled secondary, and a suggestion from the depreciation curve); used-car leases allowed with everything by hand.
- [ ] Switch for leases where the lessor pays the tax up front; wheel-tax input defaulting to Lincoln's $74; "base MSRP for this trim" label with a tax-band edge warning; salvage-title and "exempt from motor vehicle tax and fee" checkboxes. Built 2026-12-09: the wheel-tax input (a city list, none or an amount, default Lincoln) and the salvage and exempt checkboxes in the trial app (8a97b3c); the lessor switch in the engine only (`ne_lease_tax_rates()`). Still to build: the lessor switch in the app, and the MSRP label and band warning (the app says "MSRP when new ($)").
- [ ] Nebraska city sales tax rates refreshed quarterly by a script from the Department of Revenue's rate table, local rate editable.
- [ ] Depreciation options: overall BLS band (default), AAA category and iSeeCars segment, each labelled with basis and date; warning past year 7; dealer-versus-private input default 0; defaults refreshed each autumn; amounts in each year's dollars.
- [ ] Public charging default AAA Nebraska $0.367 per kWh with a toggle to fast-charging prices; public share default 10%; Nebraska gas price as a dated hint beside EIA Midwest; insurance hint from the NAIC Nebraska average premium; tires inside maintenance, labelled so.
- [ ] (README half done 2026-12-09 by agent A) Remove the plan's "EV tax credits" line; help text only for tax paid in another state (a modelled credit may come later).
- [ ] (Moved here from "Research results to decide on" 2026-12-09, sweep decision P16, provisional) CPO: add an optional "CPO rate discount (percentage points)" field, default 0, with help text citing Columbia Credit Union's 0.25% for same-brand dealer purchases? Confirmed 2026-12-09 from the auto loans page Amelia saved (0.25% down to a 5.24% floor, rates as of 2026-11-19); one lender, so an option, not a default. Amelia, 2026-12-09, earlier: "See if you can confirm the cpo discount and if so offer as an option", so this is now a build item unless she says otherwise.
- [x] (Marked settled in the README 2026-12-09 by agent A) Settled with no build work: registration refund left out for whole years; no one-plate option; Fed rate by hand quarterly (both series, by term); Experian checked quarterly; no Posit account now; EPA cross-checks kept; delivery decided after a load test; dated tables by hand before v2; MarketCheck terms read strictly; VIN lookup on request only; rate class follows purchase type; residual kept separate from the curve, compared later.

Amelia's own actions: the ruleset, auto-delete and Copilot items are under Setup; the lease-tax questions under Content.

Answers that need no work, recorded so they are not asked again:
- Refused pages: "None for now" (no pages for Amelia to fetch at present).
- PhD cairn: "Leave to its session".

## Open after the 2026-12-09 first pass (car-shopping)

Four agents worked under `_scratch/contracts/2026-12-09-dispatch.md` (local, not committed; Claude Opus 5.5 each): A reconciled the README's open threads, B and C wrote research notes (`research/2026-12-09-b-cpo-hosting-lease-features.md`, `research/2026-12-09-c-depreciation-mileage.md`), D built the Nebraska first pass (`bb96c42`).
Everything below waits on Amelia unless marked otherwise.

Blocking the test suite:
- [x] **Fixture count.** Done 2026-12-09 (Amelia: "yes change the fixture count to 34"); 515 checks pass. `tests/testthat/test-fixtures.R` expects 32 cases; D added two (periods 3 and 7), so the suite gives FAIL 1, PASS 514. D was refused permission to edit that file (outside its list) and asked the integrating session to change 32 to 34 in the test title and `expect_length(cases, 32)`; that change waits on Amelia's yes.

Nebraska (agent D):
- [ ] Confirm the reading for a car newer than the current model year: from period 3 the tax and fee use age category k - 1 (period 3 pays 0.90, period 7 pays 0.51 and the 0.70 fee), where v0 used the period number. The statute does not say so outright; check against the DMV estimator. Also unverified: that the current model year advances once per registration period.
- [x] Wheel tax default: Lincoln in the app's city list (already decided: Amelia, 2026-12-09, "Input, Lincoln default (Recommended)"); the engine argument stays 0.
- [ ] Unverified: (the exemption part is settled: confirmed 2026-12-09 from the Department of Veterans' Affairs page, see the item under the trial app) that salvage tax is rounded once after the 25% cut; that a lessor who pays tax up front charges none at signing (re-read 316 NAC 1-019.07 and Form 15).
- [x] Build (agent, no decision): wire `ne_lease_tax_rates()` into lease totals, and put `salvage_title`, `exempt_from_tax_and_fee` and `wheel_tax` on the yearly inputs. Done 2026-12-09 in `R/compare.R` (941efae, 8a97b3c); the lessor-paid-up-front switch is not offered in the trial app yet (see the build list).

Threads the README marks provisional or still open (agent A):
- [ ] Fed used-car adder: for the Federal Reserve rate option, which used-car adder applies, since the Fed has no used series: Experian's used-minus-new gap for the user's tier, a single all-borrower gap (4.84 points, Q2 2026), or the G.20 finance-company gap? The options review recommended the tier gap, or the single gap with no tier. "Fed series: Both, by term" did not cover it.
- [ ] AAA year for segment depreciation: AAA's 2025 nine categories (hybrid and EV separate) or its 2026 seven? "All three as options" did not cover it.
- [ ] Trade-in gap: should agents research the trade-in versus private-sale gap further? The options review recommended stopping, since the provider pages refused agents.
- [ ] Does "Refused pages: None for now" also cover the Douglas County Treasurer page and Lincoln code 3.20.230? If not, the provisional answer is to open them when v1's wheel-tax defaults are built.
- [ ] MarketCheck proxy: confirm or change the provisional answer (no public use through a proxy until the free tier works and automation is wanted); unclear whether "Strict reading" covered it.
- [ ] Shinylive checks: confirm or change the provisional plan (run all three before v1 from an agent-written script, cold-load timing in a real browser), and who runs them now that R is in the cloud session. Partly done 2026-12-09 by the trial app (export, local cold load about 8 s and 11 MB, see the trial-app item); left: the EPA and vPIC `download.file()` calls and the load over the internet.
- [ ] Lease tax switches (thread N5): confirm or change the provisional default that taxes trade-in equity and manufacturer lease cash on a lease (`tax_trade_in_equity`, `tax_manufacturer_cash`, both TRUE) until the Department of Revenue answers.
- [ ] Unexpired-month refund: "Leave out for whole years" rested on whole-year periods; the engine already prorates a 39-month lease, so does the refund need revisiting for lease terms that are not whole years?
- [ ] Lease extras: gap coverage and dealer money factor markup were in "Research them first" but not in agent B's brief. Research them too, or take the options review's recommendation (no separate lines)?
- [ ] Answer dates (review finding I2): the answer file dates the batch 2026-12-06 to 2026-12-09 and the README cites 2026-12-09; which day each batch was answered is Amelia's to confirm.
- [x] Settled (sweep 2026-12-09): the one-year holding-period tests were added in `a2b702a`, and the outside-calculator promise was dropped by P15 (`798c3f3`, provisional).
  Was: "Agent, no decision: the README's v0 phase promised two tests that do not exist (an amortization schedule checked against an outside calculator, and a one-year holding period total); add them or drop the promise."
- [ ] Later test cases: break-even miles once built, one-time fees (title, lien, plates), a Nebraska lease tax fixture once the Department of Revenue questions are settled.

Research results to decide on (agents B and C; recommendations are the agents', not Amelia's):
- [ ] Lease features, agent B's order: deposit opportunity cost; expected excess-wear charge default $0; an "end the lease at month k" estimate; transfer fee by hand; leave out open-end leases. The early-end estimate and transfer need a lease-balance-by-month function in `R/lease.R`.
- [ ] Research (not done): does Nebraska tax a lease transfer fee or early-termination charge?
- [ ] Hosting follow-ups agent B did not settle: Vercel Hobby's non-commercial term, Cloudflare Pages free bandwidth, Shiny Server's SSL section, whether Shiny and R fit in 1 GB; htmlwidgets chart packages and their Shinylive size, at the delivery decision.
- [ ] Late-years depreciation rate, when added: about 7.6% a year from age 7 (BLS chart, ages 7 to 10)? The article and chart data were read 2026-12-09 from pages Amelia saved: the chart matches, and BLS measured rates only to age 10 (11+ is its constant used-car rate).
- [ ] Sedan and luxury: map segments onto the existing bands (small to slower, midsize and large to typical, luxury large to faster, luxury small and midsize to typical for now) rather than add numbers?
- [ ] Asking-to-sale haircut: default 0, offered only for asking-price inputs, help text saying there is no national figure?
- [ ] Mileage baseline: switchable (15,000 default, about 14,000, custom), with the draft help text in agent C's note?
- [ ] Mileage baseline note: the BLS article (read 2026-12-09) states no yearly mileage, so whether its rates assume one stays unknown.
- [ ] Is BEA's auto profile per surviving car or per cohort (agent C's note against the 2026-12-02 and 2026-12-05 notes)? Low priority; it changes no recommendation.
- [ ] Sources Amelia might fetch, in agent C's priority order: Huang (2020), DOI 10.1111/jems.12385; Storchmann (2004), DOI 10.1023/B:PORT.0000037087.10954.72; the iSeeCars luxury small and luxury midsize pages (429); FHWA VM-1 2024 (403); the Edmunds Q3 2026 used car report (403). Optional: Wykoff (1970), Fraumeni (1997). The BLS article and its chart 1 data were saved by Amelia on 2026-12-08 and read 2026-12-09 (note C, "Confirmed later").
- [x] CPI ratio: filled 2026-12-09 from the BLS page Amelia saved (October 2026 471.387 over the 2019 average 296.000 = 1.5925); maintenance from year 6 now runs by default. Refresh with the latest month (TODO when the v1 data refresh is set up).

## Sources and assumptions (car-shopping, 2026-12-09)

The app now lists every outside figure with its link and labels every assumption (`cairns/car-shopping/R/sources.R`, shown in the app's "Sources and assumptions" section).
Two defaults it surfaced, for Amelia to decide:
- [x] **Local sales tax default.** Done 2026-12-11 (Amelia: "y" to one city choice): the city list sets both the wheel tax and the local rate, default Lincoln; local tax follows the registration address (Form 6 line 6; guide 6-373 says the same for leases).
  The app's local sales tax defaults to 1.5%, which is Omaha's rate, while the wheel tax defaults to Lincoln ($74).
  Lincoln's local rate is 1.75% (Department of Revenue rate chart effective 2027-01-01).
  Should the local rate default to Lincoln's 1.75%, so both defaults describe the same city, or stay at 1.5%?
  Recommended 2026-12-10: one "Your city" choice that sets both the wheel tax and the local sales tax rate (from the Department of Revenue chart effective 2027-01-01: Lincoln 1.75%, Omaha 1.5%, Hastings 1.5%, Grand Island 2.0%), with Other for typing both; default Lincoln.
- [x] **Electricity price default.** Done 2026-12-11 (Amelia: "y"): kept $0.13, now cited to EIA Table 5.6.B.
  The default is $0.13 a kWh; EIA's Nebraska residential price was 13.87 cents in September 2026 (preliminary), so 0.13 cuts it down rather than rounding it.
  Change the default to $0.14, or keep $0.13?
  Found 2026-12-10: EIA Table 5.6.B (year to date through September 2026) gives Nebraska residential 13.03 cents, which supports $0.13 as a year-round figure; the recommendation is to keep $0.13 and cite Table 5.6.B instead of the single month.

## Scenarios (car-shopping)

- [x] **One-setting sweep, built 2026-12-10** (Amelia: "y build the sweep"): the app's "What if one setting changes?" chart shows each car's total as years kept, miles, gas price, electricity price or savings rate moves across a fixed range (`cairns/car-shopping/R/sweep.R`).
  Leases are left out of the years sweep until the lease term is its own input.
- [ ] **Next: saved snapshots first, then named scenarios** (Amelia, 2026-12-10: "plan to do 2 or 3 I think"; then "is option 3 first easy? maybe log todo for option 2?").
  Option 3 is waiting on her answer to whether to build it now (estimate and caveat given 2026-12-10: browser-only storage).
  Option 2: two or three named versions of the settings for every car (for example "Keep 5 years, $3 gas" and "Keep 8 years, $4 gas"), with one results row per car per scenario; flexible, but it roughly triples the shared inputs and lengthens the saved link.
  Option 3: a "save this comparison" list of named links to come back to; cheapest, but the scenarios are not side by side.
  Which one, or both, and does option 2 need a task contract first?

## Delivery: trial run (car-shopping)

- [x] **Trial app built 2026-12-09** (Amelia: "y" to building `app.R` with fixed keys and four car columns, and testing the link in Shinylive first): `cairns/car-shopping/app/app.R`, with `R/compare.R` and `R/link_state.R` (tested in `tests/testthat/test-app-logic.R`). Inputs are saved in the link after "#". Checked here in a headless browser, locally and as a Shinylive export served from a local folder (`Rscript app/build-site.R`): a filled-in link restores every input, editing updates the address, the numbers match the worked example script, results appear after about 8 seconds from a local server, and a first visit downloads about 11 MB (the export is 67 MB).
- [x] **Publish the in-browser app (Amelia's settings).** Deploy from Scree (Amelia, 2026-12-09: "fine"), by the workflow `.github/workflows/car-shopping.yml` (Amelia: "go ahead with the workflow"): it runs the tests on every push that touches the cairn, and on `main` builds the app and publishes it at `<pages site>/car-shopping/`, with a small index page at the site root.
  Done 2026-12-09: Amelia switched on Pages and asked to merge ("review & go"); after a review of the whole branch, `main` was fast-forwarded to b4f101b and the workflow's test, build and deploy jobs all succeeded.
  Live at https://amelia-m.github.io/scree/car-shopping/ (checked 2026-12-09 in a headless browser: a link with inputs restores them and the totals match the engine).
  First load from this cloud session: results after about 17 seconds, about 12.4 MB downloaded; a home connection may differ, and later visits are cached.
- [ ] **Trial app gaps (agent, no decision):** plug-in hybrids and leases of used cars are not in it; the lease term is fixed to the years kept; the doc fee ($300), disposition fee ($395), overage ($0.15 a mile), gas growth (2%) and Nebraska state rate are fixed in the app, not inputs; no save-and-load file yet (the agreed backup to the link).
  Wheel tax, salvage title and the tax and fee exemption were added 2026-12-09 (Amelia: "find sources for as many of the biggest cities in nebraska as you can and then allow user to select or enter their own"; salvage "ok"; exemption "yes but list common exemptions linking to official pages about them").
- [ ] **Wheel tax amounts to confirm (Amelia can open these; they refused agents on 2026-12-09):** Omaha $50 a year per search summaries of the City of Omaha Finance Department's wheel tax FAQ (https://finance.cityofomaha.org/wheel-tax-frequently-asked-questions, 403; also https://www.cityofomaha.org/wheel-tax, 403; Omaha's code at library.municode.com, 403; the Douglas County Treasurer's site, 403); Hastings $12 per a search summary of a Lincoln Journal Star article (https://journalstar.com/news/local/govt-and-politics/wheel-tax-increase-third-in-a-row-goes-for-streets-sidewalks/article_1218a510-b43d-54f3-a57b-95dc58cad154.html, 429); Grand Island none per the Platte Institute (its city document at grand-island.com answered 404).
  No source found for Bellevue, Kearney, Fremont, Norfolk, Columbus, North Platte, Papillion, La Vista or South Sioux City; the state keeps no city list (cities notify the DMV under 18-1214, but the DMV's 2025 report gives only the range $10 to $370 and the statewide total).
  Those cities are "Other amount" in the app until a figure is found.
  The values live in `ne_wheel_tax_cities` in `R/nebraska.R`.
- [x] Agent D's assumption that an exemption under 60-3,185 still pays the other fees: confirmed 2026-12-09 from the Nebraska Department of Veterans' Affairs page (veterans.nebraska.gov/vehicletax): "The exemption only applies to the Motor Vehicle Tax and Motor Vehicle Fee. All other taxes and fees (e.g. plate fee, sales tax, wheel tax, etc.) still need to be paid." 
- [ ] **Electron wrapper (Amelia asked, 2026-12-09: "can we make it with shiny electron?"; checked 2026-12-09 from CRAN's own pages).** The current option is the `shinyelectron` package: version 0.3.0, published on CRAN 2026-12-03, needs R 4.5 or newer and Node.js 22.12 or newer with npm 11.5 or newer (plus Visual Studio Build Tools on Windows), licence AGPL 3 or later, and its README says it is "currently in the prototype/experimental stage ... Not recommended for production applications at this time". Its default strategy wraps a Shinylive export (50 to 100 MB, nothing needed on the user's machine, works offline); a "bundled" strategy ships portable R (150 to 300 MB) for packages that do not run in WebR. Its Windows demos are unsigned and show a SmartScreen warning. The older electricShine has no CRAN page or CRAN archive (both 404). Building has to happen on Amelia's laptop (this cloud session has R 4.3.3 and no Node.js), and installing Node.js and the build tools there is her call. Suggested order: `app.R`, then a Shinylive export, then `shinyelectron::export()` with the default strategy.

## Guard against local paths (suggested, not decided)

- [x] (Note sent to agent-config by Amelia, 2026-12-09: "sent"; the check itself and its six open points are now agent-config's) Add a check that refuses Windows user-folder paths (and similar machine identifiers) in tracked files: a pre-commit hook or a CI step. The path scrubbed on 2026-12-09 came in with the first commit from a file the claude.ai session wrote locally, and nothing checked for it. Amelia, 2026-12-09: "y draft note for agent-config". Drafted at `docs/agent-config-notes/2026-12-09-agent-config-local-path-guard.md`, with six open points (scope, fork repositories, a one-time history scan, where patterns live, cloud sessions, handoff wording); it records that the path came from an agent-drafted handoff; she carries it to agent-config.

## Naming and structure decisions still open

- [x] **Marginalia's role.** Claude recommended Marginalia as the *writing layer* that runs alongside every stage (notes, reflections, what was learned, why something was abandoned), and the skeleton is built that way. Amelia wanted Marginalia included but has not confirmed this role. The alternatives discussed were: (a) Marginalia as the very first capture stage, Marginalia -> Scree -> Cairns -> Trails (raw scribbles later swept into the scree pile; downside: mixes book and mountain metaphors and makes four stages); (b) Marginalia as the umbrella name for the whole collection, with Scree/Cairns/Trails as internal stages (most polished for a public site, but the stage names lose the mountain on top).
  Resolved 2026-12-09: writing layer (Amelia: "Writing layer (Recommended)").
- [x] **Side Quests.** Amelia wanted Side Quests included. It was originally proposed as a kind for tools, but she felt tools she builds to solve problems "don't really feel adventurous enough to be 'quests'", so that kind became **Gear**. Options for Side Quests now: keep it as the friendly public label for the website's "fun" section, save it for a future third kind (something genuinely adventurous, like a bigger build for its own sake), or drop it. Not in the repo yet.
  Resolved 2026-12-09: the public label for the website's "fun" section, no new kind in the repo (Amelia: "Public label for 'fun' (Recommended)").
- [ ] **Website mapping.** Proposed: Trails become the projects page of the "fun" section on amelia-m.github.io, filterable by kind (Rabbit Holes, Gear); Marginalia feeds a notes or blog section. Not confirmed.
  Amelia, 2026-12-09, asked to confirm: "I think keep tools instead of gear for now. can revisit later maybe". Taken to mean the kind is called "Tools" rather than "Gear" for now; not yet renamed in the repo (the car-shopping README says `kind: gear`), pending her confirmation of that reading. The rest of the mapping is not yet confirmed.
- [ ] **Rename the kind "Gear" to "Tools"?**
  Amelia, 2026-12-09: "I think keep tools instead of gear for now. can revisit later maybe"; read as keeping the name Tools, pending her confirmation.
  Question (sweep 2026-12-09, A 5.5): is "keep tools instead of gear for now" a rename of the kind? Her words include "can revisit later maybe", so it is not decided for her.
  If yes, change the lines that say Gear or gear in: `README.md` (Kinds), `ideas.md`, `templates/entry.md`, `docs/HANDOFF.md` and `cairns/car-shopping/README.md` (`kind: gear`).

## Content

- [ ] **Car shopping cost comparer (cairn, `cairns/car-shopping/`).** Plan drafted and scope decided 2026-12-01 (new and used, leasing in, all three rate-default options, automated depreciation with hand-entry fallback, Nebraska first).
  Background research done 2026-12-01 (five notes in `cairns/car-shopping/research/`, spot-checked).
  Follow-up done 2026-12-02: verification passes, gap research, a platform memo and 32 test fixtures (`cairns/car-shopping/fixtures/`), all checked. (At that date) 58 decisions were open in full wording under "Open threads" in that README, grouped as platform and accounts (11), financing (9), leasing (6), Nebraska (11), depreciation (11), running costs (5) and engine conventions (5) (settled 2026-12-02: stay in Scree for now; gas price defaults to EIA's weekly Midwest figure); the most pressing is the platform choice, with the platform memo as its evidence.
  The corrections the verification passes list for the 2026-12-01 notes were folded into those notes' text on 2026-12-04 (marked "corrected 2026-12-02" or "Follow-up 2026-12-02").
  Each note's "Unverified" or "Still unverified" section also lists claims still to check.
  Options review done 2026-12-05: three agents recommended an option for every open thread and an order of next steps (`cairns/car-shopping/research/2026-12-05-options-review-summary.md`); it added 5 threads (63 open now) and found that only five block the v0 engine (engine in R, and the four fixture conventions), each with a ready default.
  Amelia, 2026-12-05: "keep all four, write it in R for now", which settles all five.
  R installed in the cloud session 2026-12-06 ("Install r here").
  v0 engine built 2026-12-06 in `cairns/car-shopping/R/` with fixture tests (all 32 cases pass); formatted with Air 0.13.0 on 2026-12-06 (installed in the cloud session from its GitHub release binary, checksum checked), as its own commit.
  Totals and comparisons added 2026-12-06 (cash, loan and lease, rate scenarios and depreciation bands; `examples/compare-example.R`).
  Open (the CPI ratio was filled 2026-12-09): break-even miles; then the delivery decision and the v1 interface.
- [ ] **Keyless and demo-key API calls: carry the rule to agent-config.** On 2026-12-01 a research agent made two calls to the EIA API with the public `DEMO_KEY`, against a contract that said no API keys. Amelia decided 2026-12-02: "I think limited calls to no acct/emo apis should be fine though". A note proposing wording for agent-config's task-contract skill (with three open points: a call limit, which projects it covers, and where the rule lives) is drafted at `docs/agent-config-notes/2026-12-02-agent-config-keyless-apis.md`. Amelia, 2026-12-02: "I think I sent it". Not confirmed from here (this session has no access to agent-config); close this item once she confirms it arrived.
  Amelia, 2026-12-09: "Not sure, resend". The note is at `docs/agent-config-notes/2026-12-02-agent-config-keyless-apis.md`; she carries it to agent-config.
  Evidence found by the 2026-12-09 sweep (area A, read in agent-config's folders that agents may read without asking): agent-config's `docs/handoffs/2026-12-02-keyless-api-calls-from-scree.md` says "Received 2026-12-02 in the agent-config cloud session, pasted by Amelia".
  The rule is in agent-config's `claude/skills/task-contract/SKILL.md` ("at most 10 per endpoint, each listed in the output, the first 429 or refusal a stop") and in the global rules section "A blocked fetch is a stop".
  Not ticked: the item closes on your confirmation (see the sweep questions below).
- [ ] **Set up a free MarketCheck account and find out what it covers (Amelia; car-shopping cairn).** Decided 2026-12-02. MarketCheck's pricing page (read 2026-12-01) lists a $0 free tier: 500 calls a month, 5 calls a second, a 100-mile search radius, no third-party APIs. Its docs do not say whether a free key can call the endpoints the depreciation plan needs. With the account, check: (1) does the active listing search (`/v2/search/car/active`) work, and does it return price and mileage statistics (`stats=price,miles`) by year, make and model; (2) does the past-listings search work; (3) does MarketCheck Price (`/v2/predict/car/us/marketcheck_price`) work. Amelia makes the account (it is in her name); the key goes into the cloud environment's secure credential settings, never into chat or the repo. Agents can then run the three checks within the keyless-API limits (a handful of calls). The result settles the "MarketCheck free tier" open thread in `cairns/car-shopping/README.md`.
- [ ] **R in cloud sessions (Amelia; car-shopping cairn).** Amelia, 2026-12-06: "Install r here". Installed in this session's container only (Ubuntu packages: R 4.3.3, testthat 3.2.1, jsonlite 1.8.8; checked by reading `fixtures.json` and running a test in R). A new session will not have it: this environment's setup script is generated by agent-config's `cloud-setup-script.ps1`, research-and-docs variant ("no R"), and its header says not to edit it in place. Decide whether to regenerate it with an R variant from agent-config, or have each session install R. Also note the version gap: Ubuntu gives R 4.3.3 here, against 4.6.1 on Amelia's laptop. Air 0.13.0 was also installed in this session only (2026-12-06, Amelia: "Install air"), from the GitHub release binary, not Posit's script installer; a future session needs it again, so an R variant of the setup script should install Air too.
  Amelia, 2026-12-09: "Regenerate from agent-config (Recommended)": regenerate the setup script with an R variant that also installs Air (done in agent-config, not here).
- [ ] **Nebraska lease-tax questions for the Department of Revenue (car-shopping cairn): can wait.** Amelia, 2026-12-05: "the lease tax thing can wait". Not to be sent now. Drafted 2026-12-05; now at `cairns/car-shopping/drafts/2026-12-05-ne-revenue-lease-tax.md`: (1) does trade-in equity credited toward a lease count in the taxable lease amount under Reg-1-019.04, or reduce it as a trade-in does on a purchase; (2) is a manufacturer's lease cash applied as a capitalized cost reduction taxable. The answers settle the README's Nebraska thread on these two questions; until then the plan taxes both, behind switches (built 2026-12-09 in `total_cost_lease()`: `tax_trade_in_equity`, `tax_manufacturer_cash`; this default is the plan's recommendation, thread N5, not yet confirmed by Amelia).
- [ ] **Existing gear.** recode-studio and table-explorer were named as examples of Gear. Decide whether to add entries (or pointer entries linking to their own repos) to Scree, and at which stage (cairn or trail). Do not inspect those repos without asking Amelia first.
  Amelia, 2026-12-09: "Pointer entries (Recommended)": short trail entries linking to their own repositories, no code copied. Looking at those repositories still needs her OK.
- [ ] **PhD x skydiving license x woman (first cairn).** First estimate done on 2026-12-01 in a claude.ai session (base rates, dependence between traits, survey-bias scenarios, ACS check of the PhD share). The cairn's open threads now live in `cairns/phd-skydiver-woman/TODO.md`; next is an R rebuild from ACS data and a Quarto report. An interactive infographic is committed at `cairns/phd-skydiver-woman/infographic.html` (c4acd03) and published as an artifact; its open items are in the "Skydiver infographic" section of the cairn's `TODO.md` (moved from Setup on 2026-12-09). Still to decide: whether it becomes a Marginalia write-up, a trail, or both.

## Questions from the 2026-12-09 sweep (for Amelia)

Each names its item in the sweep's stage-1 reports (A: docs and open items, B: PhD cairn, C: car-shopping cairn).
Some repeat an open item above; they are listed here so the sweep's questions sit in one place.

- [ ] (A 5.1) Ruleset on `main` and automatic head-branch deletion (the Setup items above): you said yes on 2026-12-08; are they applied?
  It is a settings change, and agents cannot confirm it without the API.
- [ ] (A 5.2) Automatic Copilot code review (the Setup item above): is it off?
  It is an account setting.
- [ ] (A 5.3) Session links: every agent commit from 27a846d to b4f101b carries a `Claude-Session: https://claude.ai/code/session_...` trailer (read from `git log`).
  Keep them in public commit messages, and record the answer in the profile?
  The profile records only the `Co-Authored-By:` trailer and the PR footer (review finding D5).
- [ ] (A 5.4) After the history rewrite (the item under "Repository review, 2026-12-09"): reset local `main` (still the pre-rewrite 7e075b1), move the local profile aside and drop its `.git/info/exclude` line, and decide whether to ask GitHub Support to purge the old commits.
- [ ] (A 5.6) Website mapping (the item under "Naming and structure decisions still open"): still unconfirmed.
  Once Pages is on, the workflow publishes a Scree landing page (`.github/pages/index.html`) at the repository's Pages site, which may bear on the mapping.
- [ ] (A 5.7) Existing gear pointer entries (the "Existing gear" item under Content): you chose "Pointer entries"; give the two repositories' URLs and a line each, or allow an agent to look at them.
- [ ] (A 5.8) Commit c4acd03 is authored as Amelia although it carries `Co-Authored-By: Claude Opus 5.5`, and the profile says agent commits use the Claude identity.
  Leave it, or have it re-authored before push (amending is yours to approve)?
- [ ] (A 5.9) Who merged `claude/laughing-lamport-3ddfyt` into `main` on 2026-12-09 (`origin/main` fast-forwarded to b4f101b)?
  The profile keeps merging as yours every time; if it was you, the car-shopping item "Still Amelia's: merge the branch into `main`" can be ticked.
- [ ] (A 4.1) Tick the "Keyless and demo-key API calls" item under Content?
  Area A recommended yes, with the evidence now recorded in that item (agent-config's copy says it was received 2026-12-02, and the rule is in the task-contract skill and the global rules).
  Not decided by the sweep: the item closes on your confirmation, and your last word was "Not sure, resend".
- [ ] (A 4.6) Delete the merged branch `claude/laughing-lamport-3ddfyt` (remote, and any local copy)?
  Area A recommended yes, from a local session, after `cleanup-merged-branches.ps1` proves it merged, one call each, reported; its tip 2a20740 is an ancestor of `origin/main`.
  Not decided by the sweep: it is a remote delete, a separate task under the profile's clean-up rule.
- [ ] (A 4.9) Build job permissions in `.github/workflows/car-shopping.yml`: add `permissions: { contents: read, pages: read }` to the `build` job?
  Area A said probably yes: `actions/configure-pages` reads the Pages site through the API, and the top-level `permissions: contents: read` gives the token no Pages scope, so the first deploy on `main` could fail at configure-pages.
  Not decided by the sweep: the recommendation is from memory of the action and untested (no network); a run on `main` or the action's README would settle it.
- [ ] (B 4.5) Keep the 14% women's share (all USPA members, students and non-US members included) as the model's assumption for licensed US jumpers, and close question (7) of "Skydiver infographic: questions from the citation check"?
  Area B recommended keeping it: students are 8 to 12% of members (`data/inputs.csv`) with a women's share of 10 to 12% (`infographic.html`), so removing them would raise the licensed share only a few tenths of a point; the non-US share has no sex split anywhere in the repository.
  Not decided by the sweep: it asks what you intended.
- [ ] (B 4.9) The 320px tick overlap (the "contrast and narrow-width fixes" item under Setup): accept it, since 320px is below the page's stated 360px design minimum, or fix it?
  Area B recommended accepting it and recording that; the two contrast findings are fixed separately.
- [ ] (C 4.1) The trial app's defaults mix Omaha and Lincoln: local sales tax defaults to 1.5% (Omaha; `lr = 1.5` in `app/app.R`) while the wheel tax defaults to Lincoln's $74 (`wtc = "Lincoln"`).
  Should the local rate default to Lincoln's 1.75% (the README gives Lincoln 7.25% in total)?
  Area C recommended yes: a default comparison would then describe one real city; on a $32,300 taxable base it moves tax from $2,261.00 to $2,341.75.
  Caveats: links store only changed values, so a link that left the rate alone would show 1.75 afterwards (the app is not published, so no public link exists yet); `test-app-logic.R`'s first test compares against the example script's Omaha figures and may need its `shared` list to keep 1.5 explicitly.
  Not decided by the sweep: it is a user-visible default you did not decide, and the worked example uses Omaha's 1.5%.
- [ ] (B 5.1) Republish the public infographic artifact after the sweep's fixes (the occupation heading, the contrast fixes and the heading qualification)?
  Updating public content is yours to approve.
- [ ] (B 5.2) Browser check of the blocked sources (the "sources that need a check in a browser" item under Setup, plus "Skydiving Then and Now"): only you can open them.
- [ ] (B 5.3) Dead links (the "dead links" item under Setup): replacement URLs need a browser or network; dropping the UK 16% is your call.
- [ ] (B 5.4) Question (1) of "Skydiver infographic: questions from the citation check" (which survey round the 6,200 respondents belong to) needs the USPA pages.
  Low priority, since the page no longer leans on it.
- [ ] (B 5.5) License-type and instructor selectors, the ideas list and the tradespeople definitions (the Skydiver infographic items under Setup): your requests, with open decisions recorded there.
- [ ] (B 5.6) The USPA message (cairn `TODO.md`, "draft a message to USPA"; cairn `HANDOFF.md`: "She wants a message to USPA drafted later"): drafted when you say.
- [ ] (B 5.7) The cairn's website item and "Marginalia write-up, a trail, or both" (cairn `TODO.md`): yours.
- [ ] (B 5.8) Markdown snapshot of the findings doc (cairn `TODO.md`): optional, yours.
- [ ] (C 5.1) Confirm the k - 1 reading for a car newer than the current model year after period 2 (built that way in bb96c42); the statute does not say it outright.
- [ ] (C 5.2) The rest of the car-shopping "Unverified" item: salvage tax rounded once after the 25% cut; a lessor paying tax up front charges none at signing.
- [ ] (C 5.3) The provisional threads and research recommendations in the car-shopping sections above (Fed used-car adder, AAA year, trade-in gap, MarketCheck proxy, lease tax switches N5, unexpired-month refund for non-whole-year leases, lease extras gap coverage and money factor markup, answer dates I2, lease features order, Nebraska tax on lease transfer and early termination, hosting follow-ups, the 7.6% late rate, sedan and luxury mapping, asking-to-sale haircut, mileage baseline, BEA per car or per cohort, sources to fetch): each is yours, as the items say.
- [ ] (C 5.4) Merge to `main` and switch on Pages (your settings); the first load over the internet is measured after.
- [ ] (C 5.5) The Omaha, Hastings and Grand Island wheel-tax figures, from pages that refused agents (the "Wheel tax amounts to confirm" item).
- [ ] (C 5.6) The Electron wrapper: installing Node.js and the build tools is your call.
- [ ] (C 5.7) The MarketCheck account (in your name).
- [ ] (C 5.8) The Department of Revenue lease-tax questions: deferred by you ("the lease tax thing can wait", 2026-12-05), listed only so they are not lost, not to be asked again now.
- [ ] (C 5.9) Review finding A4, on no open list until now: should Argonne's MSRP be deflated at all before the `exp(0.00002 * MSRP)` term, and if so by the maintenance-and-repair CPI (as now: `R/maintenance.R` says "Argonne's formula is in 2019 dollars throughout, MSRP included") or the new-vehicle CPI, and from the car's model year rather than today?
  It moves the repair term by about $100 a year (review A4's probe).
- [ ] (C 5.10) Review finding A14, on no open list until now: should EVs and hybrids get a lower AAA maintenance base (AAA 2026's own EV comparison, or AAA 2025's EV category) instead of the gas figure?
- [ ] (C 5.11) Review finding F3, on no open list until now: keep the 41 named-mistake R test blocks (136 of the fixture checks, which cannot fail while the expected-value tests pass), drop them, or report them apart?

A 5.5 (Gear or Tools) is in the item "Rename the kind "Gear" to "Tools"?" above, and A 4.3 (commit `CLAUDE.md` and an `AGENTS.md` pointer) in the item "Commit `CLAUDE.md` and a root `AGENTS.md`?" under Setup.

## Deferred or assumed in the 2026-12-09 sweep

Open checks and deferrals from the stage-1 reports, and what part 1 of the sweep left out.

- [ ] (A 6) Assumed, not read: that the main checkout on your machine still holds an untracked local `CLAUDE.md` and the old local profile (inferred from a session's start-up context).
- [ ] (A 6) Not checked, no network: forge state (ruleset, automatic branch deletion, Pages, Copilot review).
- [ ] (A 6) The configure-pages permission (A 4.9) rests on memory of the action; a run on `main` or the action's README would settle it.
- [ ] (A 6) Running `sudo apt-get update` before `apt-get install` in the workflow (A 3.2) answers a general-practice failure mode, not one observed here; untested until the branch is pushed.
- [ ] (A 6) The one-sentence-per-line scope (review D6) comes from reading the four root files, not from a counted scan.
- [ ] (A 6) Deferred: no fix proposed for the 2026-12-09 review README's other historical lines (for example its date note); it is a dated record.
- [ ] (A 6) Root `TODO.md` Skydiver items "sources that need a check in a browser", "contrast and narrow-width fixes", "ideas to add" and "other degree types and tradespeople" cite evidence only in the ignored `_scratch/` (`citecheck/`, `check/check_template.js`, `survey-text/`, `pums/`, `tradesrc/`), the same provenance gap as review D3.
- [ ] (A 6) Inference, not checked: agent-config's `docs/cloud-environments.md` describes cloud sessions running "R 4.6.x on Linux from the environment's setup script", which suggests the R variant exists; the setup script itself was not read.
- [ ] (B 6) Not compared: the committed `infographic.html` with the live published artifact (assumed the same); the artifact's URL is recorded nowhere in the repository, and the cairn README's `links.published` is empty.
- [ ] (B 6) Not checked: any URL (no network), the citation-check reports in the main checkout's `_scratch/citecheck/`, and whether the artifact host lets the page load Google Fonts.
- [ ] (B 6) Not checked: whether `OCCP` in the local ACS extract is zero-padded (`classify.py` matches "0230" unpadded, `aggregate_educ_occ.py` pads), and the extract's 109,802 rows; the file is not in the worktree.
  For the R rebuild also: code 9920 ("Unemployed, With No Work Experience In The Last 5 Years") currently falls into REST.
- [ ] (B 6) Deferred: the PhD cairn's Markdown is a paragraph per line, not one sentence per line; a reflow would be its own commit.
- [ ] (B 6) Zotero: the CSPA fees URL and the five dead links change which sources should be saved.
- [ ] (B 6) Assumed: the rewritten-commit pairs (7e075b1 to 412ba04, c047a10 to 571508c, 34b9504 to 6b19cd7) were matched by identical subject lines; trees were not compared.
- [ ] (B 6) Assumed: `remotes/origin/main` containing 412ba04 is the local remote-tracking ref as of the last fetch, not a live `git ls-remote`.
- [ ] (C 6) Not re-read: the car-shopping research notes of 2026-12-01 to 2026-12-05, beyond the lines the README, TODO or review cite.
- [ ] (C 6) Not read beyond their titles: `test-app-logic.R` and `test-nebraska-extras.R` (they pass).
- [ ] (C 6) Not re-run: `make_fixtures.py` (the tracked `check_output.txt` was read instead).
- [ ] (C 6) The trial app was not launched or exported in the sweep; its behaviour rests on reading the code and the earlier session's headless check.
- [ ] (C 6) Review B's nit N3 (`make_fixtures.py`, tax tolerance $0.03) still stands; review B itself judged it not worth a fix.
- [ ] (C 6) Not checked: whether Air 0.11.0 (this machine) and 0.13.0 (the version the README cites) format differently.
- [ ] (C 6) Assumed: the 2026-12-09 review's "done" claim covers "the minor and nit findings in each report", read literally, which is why A10 to A15 and the B nits were reported as not done.
- [ ] (C 6) The car-shopping build list and the trial-app gaps may be mid-way in another session; the sweep's changes to `R/` and `app/app.R` could instead go to that session.
- [ ] (C 6) `.github/workflows/car-shopping.yml` runs only `on: push` and `workflow_dispatch`, not `pull_request`, so a pull request from a fork would show no test run; whether that matters is not decided.
- [ ] (C 6) One sentence per line (review D6) also applies to the car-shopping README (for example its decisions record and the Argonne paragraph); a reflow would be its own commit.
- [ ] (sweep part 1) Left out of the sweep: the R rebuild of the PhD cairn (B 3.6), a multi-day build that reads the local ACS extract; its own task.
- [ ] (sweep part 1) Left out of the sweep: one sentence per line in root `TODO.md` (A 3.1), because other sessions edit it; do it last, as its own commit.
- [ ] (sweep part 2) The five tradespeople rows added to the PhD cairn's `sources.csv` are not in the infographic's reference list, so the sweep's join check (kept outside the repository) flags them; adding them to the page is open work.
- [ ] (sweep part 2) The `cspaf` row's "re-checked 2026-12-03 (old URL node/542)" infers that the citation check opened the old URL; not checked against the citation-check reports.
- [ ] (sweep part 2) The `sudo apt-get update` lines added to `.github/workflows/car-shopping.yml` are untested until the branch is pushed; read the first CI run of both jobs.
- [ ] (sweep part 2) `argonne_cpi_ratio_as_of` in `cairns/car-shopping/R/settings.R` is still unused (review A15 named it with `experian_as_of`, which the trial app now uses).
- [ ] (sweep part 2) The PhD infographic's contrast fixes and its qualified heading are committed but not on the public artifact; republishing is Amelia's call (see the questions above).
  The lead checked the rendered file on 2026-12-09: pressed buttons 5.18 in dark mode and 5.91 in light mode; the heading ends "at the default setting".
- [ ] (sweep part 3) Question (6) of the cairn's "questions from the citation check" item is settled in substance by P1 (Australia 15.6%) but not marked answered; mark it answered if P1 is confirmed.
- [ ] (sweep part 3) Lines in the sweep's question and deferral sections still say "under Setup" for the skydiver items that P5 moved to the cairn's `TODO.md`; the pointer under Setup leads there.
- [ ] (sweep part 3) Whether the APF 2022 Annual Report itself prints 15.5% was not checked (no network); if it does, P1's lines could add "(15.5% as printed)".
- [ ] (sweep part 3) P9 replaced the profile's instruction to set the four `GIT_*` variables to the Claude identity on each commit with a quotation of the global cloud-identity rule; whether that instruction should stay is for Amelia.
- [ ] (sweep part 3) P11's commit message quotes the old folder phrase it removed (the local `git/aam` folder name); the branch is not pushed, and removing it from the message needs an amend or rewrite, which is Amelia's call; push waits for her answer.
- [ ] (sweep lead) The sweep branch's first commit, the PhD cairn infographic carried over from the pre-rewrite history, is authored as Amelia, unlike the profile's rule for agent commits; re-authoring needs an amend (see the questions above).
- [ ] (sweep lead) The local branch `agents/2026-12-08-review` holds the same PhD cairn commit on the pre-rewrite history; its change is now on `sweep-2026-12-09`; delete it once Amelia agrees (it is not in the remote's default branch, so the merged-branch exception does not cover it).
- [ ] (sweep lead) Save the 57 remaining public sources of the PhD cairn's `sources.csv` to Zotero (scree), from the synced file: waits for Zotero to be open with scree selected.
