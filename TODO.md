# TODO

Open threads for Scree, kept in full wording so nothing is lost between sessions.
Silence on an item means "not decided yet", not agreement or rejection. Only remove an item when Amelia resolves it or says to drop it.

Last updated: 2026-12-09

## Setup

- [x] **First commit and push.** Done: on 2026-12-01 local `main` and `git ls-remote origin refs/heads/main` both gave the same commit, 6b19cd7.
- [ ] **GitHub app access (optional).** The Claude GitHub integration used in the claude.ai session got `403 Resource not accessible by integration` both when creating the repo and when pushing to it. If Amelia wants Claude to push directly in future, she would need to grant the Claude GitHub app access to this repo (or all repos) in GitHub settings under Applications.
- [x] **Repo visibility.** Resolved: stays public. Amelia, 2026-12-01, asked whether to change it: "leave it". Amelia created `amelia-m/scree` herself; Claude suggested private as the safe default but did not see which she chose. Confirm, especially before linking it from the website.
  On 2026-12-01 `gh api repos/amelia-m/scree` reported it as public. Amelia to confirm that public is what she wants: under level 2, every push an agent makes is published.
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
- [x] **Zotero standing permission.** Amelia, 2026-12-01: "y". Agents may save new public items to My Library > scree and attach their files without asking; this is recorded in the local project profile.

## Repository review, 2026-12-09

- [ ] **Act on the 2026-12-09 review findings.** Four agents reviewed the repository; 60 findings (9 important) are in `docs/reviews/2026-12-09/`, ranked in its `README.md`.
  Done: the local path in `docs/HANDOFF.md` removed on this branch (`019c467`).
  Done 2026-12-09 (Amelia: "fix 3-12"): items 3 to 7 in `27a846d` and `2e36078` (lease signing tax and its switches, vector inputs, APR guard, test gaps; 459 checks); items 9 to 12 in the docs commit that follows; item 8 (README threads) dispatched to an agent.
  History scrub done 2026-12-09 (Amelia: "y", then "fine, double check everything"): `main` and `claude/laughing-lamport-3ddfyt` rewritten with git filter-branch so `docs/HANDOFF.md` never holds the path (35 commits, one line each; authors, dates, messages and final files unchanged) and force-pushed with leases (`main` 7e075b1 to 412ba04, branch ed4cf1e to bbcc115). Checked: a fresh mirror clone of GitHub, 44 commits, no trace. Commit IDs cited in tracked files were updated to the new IDs, except `cairns/phd-skydiver-woman/TODO.md` (that cairn's own session; it cites 34b9504, now 6b19cd7).
- [ ] **After the history rewrite (Amelia).** GitHub still serves the old commits to anyone with their IDs (checked 2026-12-09: 7e075b1, ed4cf1e and 34b9504 still answer) until it garbage-collects them; to purge them sooner, ask GitHub Support (their "removing sensitive data" process). Anyone who cloned the public repository before 2026-12-09 keeps the old history. On your machine: `git fetch`, then on a clean tree `git checkout main` and `git reset --hard origin/main`; delete or reset any local copy of `claude/laughing-lamport-3ddfyt` the same way.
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
- [ ] Switch for leases where the lessor pays the tax up front; wheel-tax input defaulting to Lincoln's $74; "base MSRP for this trim" label with a tax-band edge warning; salvage-title and "exempt from motor vehicle tax and fee" checkboxes.
- [ ] Nebraska city sales tax rates refreshed quarterly by a script from the Department of Revenue's rate table, local rate editable.
- [ ] Depreciation options: overall BLS band (default), AAA category and iSeeCars segment, each labelled with basis and date; warning past year 7; dealer-versus-private input default 0; defaults refreshed each autumn; amounts in each year's dollars.
- [ ] Public charging default AAA Nebraska $0.367 per kWh with a toggle to fast-charging prices; public share default 10%; Nebraska gas price as a dated hint beside EIA Midwest; insurance hint from the NAIC Nebraska average premium; tires inside maintenance, labelled so.
- [ ] (README half done 2026-12-09 by agent A) Remove the plan's "EV tax credits" line; help text only for tax paid in another state (a modelled credit may come later).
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
- [ ] Should the interface default wheel tax to Lincoln's $74 for every user? The engine argument defaults to 0 so existing totals do not change.
- [ ] Unverified: that a car exempt under 60-3,185 still pays the registration fee, fund fees, alternative fuel fee and wheel tax (check 60-3,160 and the DMV exemption page); that salvage tax is rounded once after the 25% cut; that a lessor who pays tax up front charges none at signing (re-read 316 NAC 1-019.07 and Form 15).
- [ ] Build (agent, no decision): wire `ne_lease_tax_rates()` into lease totals, and put `salvage_title`, `exempt_from_tax_and_fee` and `wheel_tax` on the yearly inputs when the interface is built.

Threads the README marks provisional or still open (agent A):
- [ ] Fed used-car adder: for the Federal Reserve rate option, which used-car adder applies, since the Fed has no used series: Experian's used-minus-new gap for the user's tier, a single all-borrower gap (4.84 points, Q2 2026), or the G.20 finance-company gap? The options review recommended the tier gap, or the single gap with no tier. "Fed series: Both, by term" did not cover it.
- [ ] AAA year for segment depreciation: AAA's 2025 nine categories (hybrid and EV separate) or its 2026 seven? "All three as options" did not cover it.
- [ ] Trade-in gap: should agents research the trade-in versus private-sale gap further? The options review recommended stopping, since the provider pages refused agents.
- [ ] Does "Refused pages: None for now" also cover the Douglas County Treasurer page and Lincoln code 3.20.230? If not, the provisional answer is to open them when v1's wheel-tax defaults are built.
- [ ] MarketCheck proxy: confirm or change the provisional answer (no public use through a proxy until the free tier works and automation is wanted); unclear whether "Strict reading" covered it.
- [ ] Shinylive checks: confirm or change the provisional plan (run all three before v1 from an agent-written script, cold-load timing in a real browser), and who runs them now that R is in the cloud session.
- [ ] Lease tax switches (thread N5): confirm or change the provisional default that taxes trade-in equity and manufacturer lease cash on a lease (`tax_trade_in_equity`, `tax_manufacturer_cash`, both TRUE) until the Department of Revenue answers.
- [ ] Unexpired-month refund: "Leave out for whole years" rested on whole-year periods; the engine already prorates a 39-month lease, so does the refund need revisiting for lease terms that are not whole years?
- [ ] Lease extras: gap coverage and dealer money factor markup were in "Research them first" but not in agent B's brief. Research them too, or take the options review's recommendation (no separate lines)?
- [ ] Answer dates (review finding I2): the answer file dates the batch 2026-12-06 to 2026-12-09 and the README cites 2026-12-09; which day each batch was answered is Amelia's to confirm.
- [ ] Agent, no decision: the README's v0 phase promised two tests that do not exist (an amortization schedule checked against an outside calculator, and a one-year holding period total); add them or drop the promise. Later test cases: break-even miles once built, one-time fees (title, lien, plates), a Nebraska lease tax fixture once the Department of Revenue questions are settled.

Research results to decide on (agents B and C; recommendations are the agents', not Amelia's):
- [ ] CPO: add an optional "CPO rate discount (percentage points)" field, default 0, with help text citing Columbia Credit Union's 0.25% for same-brand dealer purchases? Confirmed 2026-12-09 from the auto loans page Amelia saved (0.25% down to a 5.24% floor, rates as of 2026-11-19); one lender, so an option, not a default. Amelia, 2026-12-09, earlier: "See if you can confirm the cpo discount and if so offer as an option", so this is now a build item unless she says otherwise.
- [ ] Lease features, agent B's order: deposit opportunity cost; expected excess-wear charge default $0; an "end the lease at month k" estimate; transfer fee by hand; leave out open-end leases. The early-end estimate and transfer need a lease-balance-by-month function in `R/lease.R`.
- [ ] Research (not done): does Nebraska tax a lease transfer fee or early-termination charge?
- [ ] Hosting follow-ups agent B did not settle: Vercel Hobby's non-commercial term, Cloudflare Pages free bandwidth, Shiny Server's SSL section, whether Shiny and R fit in 1 GB; htmlwidgets chart packages and their Shinylive size, at the delivery decision.
- [ ] Late-years depreciation rate, when added: about 7.6% a year from age 7 (BLS chart, ages 7 to 10)? The article and chart data were read 2026-12-09 from pages Amelia saved: the chart matches, and BLS measured rates only to age 10 (11+ is its constant used-car rate).
- [ ] Sedan and luxury: map segments onto the existing bands (small to slower, midsize and large to typical, luxury large to faster, luxury small and midsize to typical for now) rather than add numbers?
- [ ] Asking-to-sale haircut: default 0, offered only for asking-price inputs, help text saying there is no national figure?
- [ ] Mileage baseline: switchable (15,000 default, about 14,000, custom), with the draft help text in agent C's note?
- [ ] Mileage baseline note: the BLS article (read 2026-12-09) states no yearly mileage, so whether its rates assume one stays unknown.
- [ ] Is BEA's auto profile per surviving car or per cohort (agent C's note against the 2026-12-02 and 2026-12-05 notes)? Low priority; it changes no recommendation.
- [ ] Sources Amelia might fetch, in agent C's priority order: the BLS article "A consumption measure for automobiles" (MLR 2024) and its chart-1 data (bls.gov answers 403 to agents); Huang (2020), DOI 10.1111/jems.12385; Storchmann (2004), DOI 10.1023/B:PORT.0000037087.10954.72; the iSeeCars luxury small and luxury midsize pages (429); FHWA VM-1 2024 (403); the Edmunds Q3 2026 used car report (403). Optional: Wykoff (1970), Fraumeni (1997).
- [x] CPI ratio: filled 2026-12-09 from the BLS page Amelia saved (October 2026 471.387 over the 2019 average 296.000 = 1.5925); maintenance from year 6 now runs by default. Refresh with the latest month (TODO when the v1 data refresh is set up).

## Delivery: trial run (car-shopping)

- [x] **Trial app built 2026-12-09** (Amelia: "y" to building `app.R` with fixed keys and four car columns, and testing the link in Shinylive first): `cairns/car-shopping/app/app.R`, with `R/compare.R` and `R/link_state.R` (tested in `tests/testthat/test-app-logic.R`). Inputs are saved in the link after "#". Checked here in a headless browser, locally and as a Shinylive export served from a local folder (`Rscript app/build-site.R`): a filled-in link restores every input, editing updates the address, the numbers match the worked example script, results appear after about 8 seconds from a local server, and a first visit downloads about 11 MB (the export is 67 MB).
- [ ] **Publish the in-browser app (Amelia's settings).** Decide how GitHub Pages serves `_site/` (it is ignored by git now): a GitHub Actions workflow that runs `app/build-site.R` and deploys, or a committed build on a `gh-pages` branch; then switch on Pages in the repository settings. The first-load time over the internet is not measured yet.
- [ ] **Trial app gaps (agent, no decision):** plug-in hybrids and leases of used cars are not in it; the lease term is fixed to the years kept; the doc fee ($300), disposition fee ($395), overage ($0.15 a mile), gas growth (2%) and Nebraska state rate are fixed in the app, not inputs; no save-and-load file yet (the agreed backup to the link); no wheel tax, salvage or exemption inputs.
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
- [ ] **Set up a free MarketCheck account and find out what it covers (Amelia; car-shopping cairn).** Decided 2026-12-02. MarketCheck's pricing page (read 2026-12-01) lists a $0 free tier: 500 calls a month, 5 calls a second, a 100-mile search radius, no third-party APIs. Its docs do not say whether a free key can call the endpoints the depreciation plan needs. With the account, check: (1) does the active listing search (`/v2/search/car/active`) work, and does it return price and mileage statistics (`stats=price,miles`) by year, make and model; (2) does the past-listings search work; (3) does MarketCheck Price (`/v2/predict/car/us/marketcheck_price`) work. Amelia makes the account (it is in her name); the key goes into the cloud environment's secure credential settings, never into chat or the repo. Agents can then run the three checks within the keyless-API limits (a handful of calls). The result settles the "MarketCheck free tier" open thread in `cairns/car-shopping/README.md`.
- [ ] **R in cloud sessions (Amelia; car-shopping cairn).** Amelia, 2026-12-06: "Install r here". Installed in this session's container only (Ubuntu packages: R 4.3.3, testthat 3.2.1, jsonlite 1.8.8; checked by reading `fixtures.json` and running a test in R). A new session will not have it: this environment's setup script is generated by agent-config's `cloud-setup-script.ps1`, research-and-docs variant ("no R"), and its header says not to edit it in place. Decide whether to regenerate it with an R variant from agent-config, or have each session install R. Also note the version gap: Ubuntu gives R 4.3.3 here, against 4.6.1 on Amelia's laptop. Air 0.13.0 was also installed in this session only (2026-12-06, Amelia: "Install air"), from the GitHub release binary, not Posit's script installer; a future session needs it again, so an R variant of the setup script should install Air too.
  Amelia, 2026-12-09: "Regenerate from agent-config (Recommended)": regenerate the setup script with an R variant that also installs Air (done in agent-config, not here).
- [ ] **Nebraska lease-tax questions for the Department of Revenue (car-shopping cairn): can wait.** Amelia, 2026-12-05: "the lease tax thing can wait". Not to be sent now. Drafted 2026-12-05; now at `cairns/car-shopping/drafts/2026-12-05-ne-revenue-lease-tax.md`: (1) does trade-in equity credited toward a lease count in the taxable lease amount under Reg-1-019.04, or reduce it as a trade-in does on a purchase; (2) is a manufacturer's lease cash applied as a capitalized cost reduction taxable. The answers settle the README's Nebraska thread on these two questions; until then the plan taxes both, behind switches (built 2026-12-09 in `total_cost_lease()`: `tax_trade_in_equity`, `tax_manufacturer_cash`; this default is the plan's recommendation, thread N5, not yet confirmed by Amelia).
- [ ] **Existing gear.** recode-studio and table-explorer were named as examples of Gear. Decide whether to add entries (or pointer entries linking to their own repos) to Scree, and at which stage (cairn or trail). Do not inspect those repos without asking Amelia first.
  Amelia, 2026-12-09: "Pointer entries (Recommended)": short trail entries linking to their own repositories, no code copied. Looking at those repositories still needs her OK.
- [ ] **PhD x skydiving license x woman (first cairn).** Already underway. Next: pick the reference population and denominator, find base rates for each trait, model the dependence between traits rather than multiplying marginals, and decide whether it becomes a Marginalia write-up, a trail, or both. Claude offered to help with base rates and the dependency modeling.
