# TODO

Open threads for Scree, kept in full wording so nothing is lost between sessions.
Silence on an item means "not decided yet", not agreement or rejection. Only remove an item when Amelia resolves it or says to drop it.

Last updated: 2026-12-09

## Setup

- [x] **First commit and push.** Done: on 2026-12-01 local `main` and `git ls-remote origin refs/heads/main` both gave the same commit, 34b9504.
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
  Amelia, 2026-12-05: "Commit the profile" (correcting an earlier reply that Claude had misread as deferring this). Decided: `.agents/project-profile.md` stays committed; it already is, on branch `claude/laughing-lamport-3ddfyt` (last changed in 4165af5). Still to do before that branch merges: compare it with the local copy on Amelia's machine and carry over anything missing (at least the Zotero standing permission), checking nothing private comes with it; a session on her machine can do that.
- [x] **Zotero standing permission.** Amelia, 2026-12-01: "y". Agents may save new public items to My Library > scree and attach their files without asking; this is recorded in the local project profile.

## Repository review, 2026-12-09

- [ ] **Act on the 2026-12-09 review findings.** Four agents reviewed the repository; 60 findings (9 important) are in `docs/reviews/2026-12-09/`, ranked in its `README.md`.
  Done: the local path in `docs/HANDOFF.md` removed on this branch (`c19f95e`).
  Done 2026-12-09 (Amelia: "fix 3-12"): items 3 to 7 in `7dac326` and `686e96a` (lease signing tax and its switches, vector inputs, APR guard, test gaps; 459 checks); items 9 to 12 in the docs commit that follows; item 8 (README threads) dispatched to an agent.
  Amelia decides: whether to scrub that path from the history of `main` (a history rewrite and force-push), and whether her USPA licence number stays in the PhD cairn (that cairn belongs to another session).
  Each report's "Deferred or not checked" section lists what was not checked, with the check that would settle it.

## Follow-ups from the 2026-12-09 answers (car-shopping)

Answers recorded verbatim in `cairns/car-shopping/research/2026-12-09-open-questions-answers.md`.

Research for agents (needs a task contract first):
- [ ] Confirm the certified pre-owned rate discount (one credit union, 0.25%, seen only in a snippet; its PDF returned 429); if confirmed, offer it as an option.
- [ ] Research Storchmann (2004) and the BEA auto depreciation profile for a possible late depreciation rate, and list what agents cannot access that Amelia might fetch.
- [ ] Research the unresearched hosting options: self-hosted Shiny Server, other static and proxy hosts, JavaScript chart libraries and their sizes.
- [ ] Research the unresearched lease features (early termination, security deposits, open-end leases, lease transfers, excess wear) before deciding how to model them.
- [ ] Research sedan and luxury depreciation figures (iSeeCars' luxury and sedan pages were not opened).
- [ ] Research the discount from listing asking price to sale price.
- [ ] Research the mileage baseline: the BLS article (if reachable) and other sources; likely a switchable baseline with information on each option.
- [ ] Find whether AAA 2026 gives each category's average price, needed to turn its dollars a year into a depreciation rate.
- [ ] Read Neb. Rev. Stat. 60-3,187(6) and 60-3,190(9) in full for a car newer than the current model year after its second period; fix the code if needed; add fixtures for periods 3 and 7.
- [ ] Retry the BLS API once for the maintenance CPI ratio (series CUUR0000SETD, latest month over the 2019 average); stop on any refusal.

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
- [ ] Remove the plan's "EV tax credits" line; help text only for tax paid in another state (a modelled credit may come later).
- [ ] Settled with no build work: registration refund left out for whole years; no one-plate option; Fed rate by hand quarterly (both series, by term); Experian checked quarterly; no Posit account now; EPA cross-checks kept; delivery decided after a load test; dated tables by hand before v2; MarketCheck terms read strictly; VIN lookup on request only; rate class follows purchase type; residual kept separate from the curve, compared later.

Amelia's own actions: the ruleset, auto-delete and Copilot items are under Setup; the lease-tax questions under Content.

Answers that need no work, recorded so they are not asked again:
- Refused pages: "None for now" (no pages for Amelia to fetch at present).
- PhD cairn: "Leave to its session".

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
  Open: fill `argonne_cpi_ratio` in `R/settings.R` (BLS series CUUR0000SETD, latest month divided by the 2019 annual average; the BLS API refused an agent on 2026-12-06 with its daily limit, so Amelia reads the two numbers or an agent retries another day); break-even miles; then the delivery decision and the v1 interface.
- [ ] **Keyless and demo-key API calls: carry the rule to agent-config.** On 2026-12-01 a research agent made two calls to the EIA API with the public `DEMO_KEY`, against a contract that said no API keys. Amelia decided 2026-12-02: "I think limited calls to no acct/emo apis should be fine though". A note proposing wording for agent-config's task-contract skill (with three open points: a call limit, which projects it covers, and where the rule lives) is drafted at `docs/agent-config-notes/2026-12-02-agent-config-keyless-apis.md`. Amelia, 2026-12-02: "I think I sent it". Not confirmed from here (this session has no access to agent-config); close this item once she confirms it arrived.
  Amelia, 2026-12-09: "Not sure, resend". The note is at `docs/agent-config-notes/2026-12-02-agent-config-keyless-apis.md`; she carries it to agent-config.
- [ ] **Set up a free MarketCheck account and find out what it covers (Amelia; car-shopping cairn).** Decided 2026-12-02. MarketCheck's pricing page (read 2026-12-01) lists a $0 free tier: 500 calls a month, 5 calls a second, a 100-mile search radius, no third-party APIs. Its docs do not say whether a free key can call the endpoints the depreciation plan needs. With the account, check: (1) does the active listing search (`/v2/search/car/active`) work, and does it return price and mileage statistics (`stats=price,miles`) by year, make and model; (2) does the past-listings search work; (3) does MarketCheck Price (`/v2/predict/car/us/marketcheck_price`) work. Amelia makes the account (it is in her name); the key goes into the cloud environment's secure credential settings, never into chat or the repo. Agents can then run the three checks within the keyless-API limits (a handful of calls). The result settles the "MarketCheck free tier" open thread in `cairns/car-shopping/README.md`.
- [ ] **R in cloud sessions (Amelia; car-shopping cairn).** Amelia, 2026-12-06: "Install r here". Installed in this session's container only (Ubuntu packages: R 4.3.3, testthat 3.2.1, jsonlite 1.8.8; checked by reading `fixtures.json` and running a test in R). A new session will not have it: this environment's setup script is generated by agent-config's `cloud-setup-script.ps1`, research-and-docs variant ("no R"), and its header says not to edit it in place. Decide whether to regenerate it with an R variant from agent-config, or have each session install R. Also note the version gap: Ubuntu gives R 4.3.3 here, against 4.6.1 on Amelia's laptop. Air 0.13.0 was also installed in this session only (2026-12-06, Amelia: "Install air"), from the GitHub release binary, not Posit's script installer; a future session needs it again, so an R variant of the setup script should install Air too.
  Amelia, 2026-12-09: "Regenerate from agent-config (Recommended)": regenerate the setup script with an R variant that also installs Air (done in agent-config, not here).
- [ ] **Nebraska lease-tax questions for the Department of Revenue (car-shopping cairn): can wait.** Amelia, 2026-12-05: "the lease tax thing can wait". Not to be sent now. Drafted 2026-12-05; now at `cairns/car-shopping/drafts/2026-12-05-ne-revenue-lease-tax.md`: (1) does trade-in equity credited toward a lease count in the taxable lease amount under Reg-1-019.04, or reduce it as a trade-in does on a purchase; (2) is a manufacturer's lease cash applied as a capitalized cost reduction taxable. The answers settle the README's Nebraska thread on these two questions; until then the plan taxes both, behind switches (built 2026-12-09 in `total_cost_lease()`: `tax_trade_in_equity`, `tax_manufacturer_cash`; this default is the plan's recommendation, thread N5, not yet confirmed by Amelia).
- [ ] **Existing gear.** recode-studio and table-explorer were named as examples of Gear. Decide whether to add entries (or pointer entries linking to their own repos) to Scree, and at which stage (cairn or trail). Do not inspect those repos without asking Amelia first.
  Amelia, 2026-12-09: "Pointer entries (Recommended)": short trail entries linking to their own repositories, no code copied. Looking at those repositories still needs her OK.
- [ ] **PhD x skydiving license x woman (first cairn).** Already underway. Next: pick the reference population and denominator, find base rates for each trait, model the dependence between traits rather than multiplying marginals, and decide whether it becomes a Marginalia write-up, a trail, or both. Claude offered to help with base rates and the dependency modeling.
