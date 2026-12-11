# Repository review, 2026-12-09

Commit IDs in this folder were updated on 2026-12-09 after the history rewrite that removed the local path (finding D1); every commit got a new ID, and the IDs here are the new ones.

Four agents (Claude Code, Claude Opus 5.5) reviewed the whole repository under [contract.md](contract.md), one dimension each, read-only.
Reports: [code](2026-12-09-a-code.md), [tests](2026-12-09-b-tests.md), [documents](2026-12-09-c-docs.md), [hygiene](2026-12-09-d-hygiene.md).
Counts: code 1 important, 6 minor, 8 nits; tests 1, 8, 5; documents 4, 9, 4; hygiene 3, 5, 6.

How the integrating session checked them: each report has its sections and no em dashes; findings reproduced, listed below with what was run.
Findings not marked reproduced rest on the agent's own evidence in its report.

## Ranked for action

Exposure, in a public repository:
1. A local Windows path naming Amelia's user account was in `docs/HANDOFF.md` (hygiene D1).
   Reproduced, and removed on this branch in `019c467`; the value stays in the history of `main` since its first commit, and scrubbing that (history rewrite and force-push) was Amelia's decision; she chose it and it was done 2026-12-09 (see `TODO.md`, "Repository review, 2026-12-09").
2. Amelia's own USPA licence number and issue date are in the PhD cairn's files (hygiene D2).
   Presence reproduced (`git grep` lists the files; the number was not printed).
   That cairn belongs to another session (the 2026-12-09 sweep reads this session as the cairn's own; see the sweep's `decisions.md`, P0, pending Amelia's confirmation); whether the number stays public is Amelia's decision.

Wrong results or untested money paths:
3. The lease's forgone interest is untested (tests F1).
   Reproduced: deleting it from a copy of `R/totals.R` left all 433 checks passing.
4. The example leaves Nebraska tax off the lease's amounts due at signing, $161 low on every lease row (code A1).
   Source quote reproduced (`research/2026-12-01-nebraska-taxes-fees.md` line 67); the engine has no switch for this tax yet.
5. `dep_resale_value()` and `ne_sales_tax()` collapse vector input to one value (code A2).
   Reproduced.
6. APR units are mixed (percent from `loan_rate_scenarios()`, decimal into `loan_schedule()`) with no guard (code A3).
   Reproduced: `loan_schedule(25000, 6.15, 60)` gives a $12,812.50 payment without warning.
7. Smaller test gaps: Nebraska base-tax table edges, loans paid off before sale, used-car maintenance, a test that passes with its guard removed (tests F2, F6 to F8).
   F6 reproduced.

Lost or stale records:
8. The cairn README does not show the 2026-12-06 to 2026-12-09 answers: 52 threads not marked settled, and three half-answered threads on no list (documents I3, I4).
9. `docs/HANDOFF.md` is stale and contradicts the profile, which points agents to it (documents I1, hygiene D4).
10. The ruleset and auto-delete answers carry two dates (documents I2).
    From the session: they were given on 2026-12-08, so `TODO.md`'s 2026-12-09 is wrong.
11. Tracked files cite evidence that lives only in the ignored `_scratch/` folder, including the expected-value script behind `test-totals.R` (hygiene D3, tests F4).
12. Test counts and other figures out of date (documents M1: README says 426, the suite gives 433, reproduced), duplicated TODO items, and the minor and nit findings in each report.

## Deferred by the agents

Each report's "Deferred or not checked" section lists what was not checked and the check that would settle it; `TODO.md` points here until each is resolved.
