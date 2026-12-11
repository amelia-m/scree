# Provisional decisions of the 2026-12-09 sweep

Amelia asked on 2026-12-08: "for outstanding items that are questions, if there is a strong recommendation or an easy revert, log those decisions and dispatch agents to do a first pass and I'll confirm later".
Each decision below is provisional, the agent's decision, for Amelia to confirm.
Each is one commit with the subject "P<n>: ..." on the branch `sweep-2026-12-09`, and the root `TODO.md` lists them under "Provisional decisions of 2026-12-09 (for Amelia to confirm)".
Report items are named by letter, section and number from the sweep's stage-1 reports (A: docs and open items, B: PhD cairn, C: car-shopping cairn); the reports themselves were not committed.

Undo: re-tested 2026-12-10 at `9cb4cc3` with `git revert --no-commit` and `git revert --abort`.
P1, P4, P6, P7, P10, P11, P12 and P14 revert cleanly on their own.
P2, P3, P5, P8, P9, P13, P15 and P16 now conflict, because later bookkeeping and review-fix commits edit the same lines of root `TODO.md`, the cairn's `TODO.md` or the profile; undoing one means its `git revert` plus a hand resolve of those lines, or editing the lines its commit names by hand.
The earlier order (P4 before P3, P3 before P2, P2 before P5) was tested at the tip after P16 and no longer suffices on its own.

Review first: P6 and P14 change model behaviour or semantics, not only notes.
P6 changes the PhD model's scenario labels and expected outputs; P14 records a reading of opportunity cost that differs from Amelia's 2026-12-06 record.

## Two readings the sweep relied on

Both are provisional, the agent's reading, for Amelia to confirm.

- **PhD cairn ownership.**
  The root `TODO.md` records Amelia's answer to the car-shopping session, "PhD cairn: 'Leave to its session'".
  The session running this sweep is the PhD cairn's own session (it built the infographic and committed c4acd03), so the sweep read that answer as allowing it to edit `cairns/phd-skydiver-woman/`.
- **Report A's reading in agent-config.**
  Report A read a few files in agent-config's `docs/` and `claude/skills/` folders, outside this repository.
  The global rules let agents read those folders without asking, so the findings resting on them were kept: A 1.13 (the keyless-API note's status line) and the evidence added to the keyless-API item in `TODO.md`.

## Decisions

### P0: the PhD cairn is this session's own

Provisional, agent's reading, for Amelia to confirm.

- Question: may the session running this sweep edit `cairns/phd-skydiver-woman/`, given her answer "PhD cairn: 'Leave to its session'"?
- Answer: yes, reading this session as the PhD cairn's own session (see "PhD cairn ownership" above); P1 to P7 and the sweep's other PhD cairn commits rest on it.
- Commit: none.
  Undo: revert the sweep's commits that touch the PhD cairn, listed by `git log main..sweep-2026-12-09 -- cairns/phd-skydiver-woman`.

### P1 (B 4.1): Australia's women's share

Provisional, agent's decision, for Amelia to confirm.

- Question: 15.5% or 15.6% for Australia's women's share?
- Answer: 15.6%, in the notes text of `women_share_world_active` in `data/inputs.csv` and the "Other federations" line of the cairn `HANDOFF.md`.
- Why: 455 / 2,923 = 15.57%, computed, not read from the report; the page already says 15.6%.
  The model's 0.15 world share does not change.
  The `sources.csv` row was already changed by the sweep's part 2 (f8169c5).
  Whether the APF 2022 Annual Report itself prints 15.5% was not checked (no network); if it does, "(15.5% as printed)" could be added.
- Not done: question (6) of the cairn's citation-check item, which this settles, was left open because P1 was limited to the two files.
- Commit: dd10367.
  Undo: git revert dd10367.

### P2 (B 4.2): the naive rate in the cairn HANDOFF

Provisional, agent's decision, for Amelia to confirm.

- Question: where did the cairn `HANDOFF.md`'s 0.013% license rate, and the naive 347, come from?
- Answer: the "Independence fails" line now uses the page's figures, about 0.011% licensed (the model's 28,000 of 262 million) and about 286 US women; question (2) of the citation-check item in the cairn `TODO.md` is marked answered.
- Why: the page and the model agree on 28,000 and 262 million, and the handoff should match them.
  The old figure's likely arithmetic, an inference recorded nowhere: all US USPA members over US adults 25+ (41,000 x 74% = 30,340, divided by 235,934,112 = 0.0129%), and 262 million x 2% x 0.013% x 51% = 347.
- Commit: 8622918.
  Undo: git revert 8622918 (revert P4 and P3 first).

### P3 (B 4.3): the "about 40%" cut

Provisional, agent's decision, for Amelia to confirm.

- Question: what comparison gave "correcting the PhD share cut the US estimate by about 40%"?
- Answer: it cannot be reproduced from the repository; the cairn `HANDOFF.md` now says the change lowered the US PhD estimates, the share change alone (about 77.5% to 60%) being a cut of about 23%, and that the earlier "about 40%" could not be reproduced; question (3) is marked answered.
- Why: 1 - 0.60 / 0.775 = 0.226; the page already says only that the estimates went down.
- Commit: be74ae9.
  Undo: git revert be74ae9 (revert P4 first).

### P4 (B 4.4): the misread Wikipedia revision

Provisional, agent's decision, for Amelia to confirm.

- Question: which Wikipedia table and revision was misread?
- Answer: "not recorded"; question (4) is marked answered.
- Why: only the claude.ai research session could say, and the page and `data/sources.csv` already state that the revision is not recorded.
- Commit: 0adfa6f.
  Undo: git revert 0adfa6f.

### P5 (B 4.6): where the skydiver items live

Provisional, agent's decision, for Amelia to confirm.

- Question: should the root `TODO.md`'s "Skydiver infographic" items and "Save the skydiver sources to Zotero" move to the cairn's `TODO.md`?
- Answer: yes; the eight "Skydiver infographic" items and the Zotero item moved word for word into a new "Skydiver infographic" section of `cairns/phd-skydiver-woman/TODO.md`, with one pointer line left under Setup in the root file.
  The root PhD cairn item and the cairn `HANDOFF.md` "Open items" line, which named the old place, now name the cairn's `TODO.md`.
  The sweep's question and deferral sections stay in the root file, and their "under Setup" references reach the items through the pointer.
- Why: the root file already said the cairn's open threads live in the cairn's `TODO.md`, and the items sat under the root's "Setup" heading, where they did not belong.
- Commit: deb82a0.
  Undo: git revert deb82a0 (revert P4, P3 and P2 first).

### P6 (B 4.7): a central scenario in the expected outputs

Provisional, agent's decision, for Amelia to confirm.
Review first: it changes the model's scenario labels and expected outputs.

- Question: should `data/expected_outputs.csv` check the page's headline?
- Answer: yes; in `reference/python/model_scenarios.py` the k = 1.25 scenario is renamed `mild_over_response_125` (the label `mild_over_response` was used for both 1.2 and 1.25) and a scenario `central` (k = 1.35, plausible) is added, and the CSV was regenerated with `python -I`.
  It now has 56 data rows (7 scenarios x 8); the eight 1.25 rows changed only their label, eight `central` rows were added, and every other row is byte-identical.
  The cairn `HANDOFF.md` row and scenario counts were updated to match.
- Why: the page's default k is 1.35 (`response_ratio` in `data/inputs.csv`), but no row had it, so an R rebuild could not be checked against the headline.
- Commit: 050c8ac.
  Undo: git revert 050c8ac.

### P7 (B 4.8): the US adults denominator

Provisional, agent's decision, for Amelia to confirm.

- Question: keep the model's 262 million US adults 18+, which has no source?
- Answer: keep it for now, with a note in the cairn `HANDOFF.md` that the committed ACS 2024 PUMS aggregate `data/acs2024_educ_by_sex_age.csv` sums to 267,241,508 adults 18+, and switch at the R rebuild.
- Why: switching now would make the page and `data/expected_outputs.csv` disagree; the switch raises every "1 in N" by about 2%.
  The sum was checked with quote-aware CSV parsing (one education label holds a comma); its 25+ rows give 235,934,112, the figure the handoff already quotes.
- Commit: ea72c92.
  Undo: git revert ea72c92.

### P8 (A 4.2): GitHub app access

Provisional, agent's decision, for Amelia to confirm.

- Question: close the root `TODO.md` item on granting the Claude GitHub app access to this repository?
- Answer: closed as "not needed: Claude Code sessions push with git".
- Why: the 403 came from a claude.ai session's GitHub integration; agent sessions since then have pushed to this repository with git.
- Commit: 4cbebcd.
  Undo: git revert 4cbebcd.

### P9 (A 4.4): the profile's cloud-session identity line

Provisional, agent's decision, for Amelia to confirm.

- Question: update the profile's line that cloud sessions set Amelia's name through the `GIT_AUTHOR_*` and `GIT_COMMITTER_*` variables, so agents set those four variables on each commit?
- Answer: replaced by a quotation of the current global rule (Amelia, 2026-12-09: "Cloud sessions commit as the container's own identity, `Claude <noreply@anthropic.com>`") and the rule's instruction that a session whose setup still sets her name declines a harness request to re-author a commit.
- Why: the global rule changed on 2026-12-09, reversing 2026-11-04, so the line's premise is stale.
- Commit: 029584c.
  Undo: git revert 029584c.

### P10 (A 4.5): branch clean-up in cloud sessions

Provisional, agent's decision, for Amelia to confirm.

- Question: how does a cloud session do the profile's branch clean-up?
- Answer: a profile line says that in a cloud session without PowerShell, branch clean-up waits for a local session.
- Why: the clean-up script is PowerShell and lives in agent-config, and the global rules say the cloud proxy refuses branch deletes.
- Commit: 8eeb76c.
  Undo: git revert 8eeb76c.

### P11 (A 4.7): local folder layout in docs/HANDOFF.md

Provisional, agent's decision, for Amelia to confirm.

- Question: drop the local folder names from the local-clone line and the reading rule in `docs/HANDOFF.md`?
- Answer: yes; the local-clone line now says only "on Amelia's machine" (it already began so), and the reading rule names "sibling folders next to this clone".
- Why: the global rules keep local layout out of public notes; the exposure is low.
- Commit: 6b1460b.
  Undo: git revert 6b1460b.

### P12 (A 4.8): work-repository names in the local-path guard note

Provisional, agent's decision, for Amelia to confirm.

- Question: remove the work-repository names from the scope point of `docs/agent-config-notes/2026-12-09-agent-config-local-path-guard.md`?
- Answer: yes; it now says "Work repositories" with no examples.
- Why: a public repository need not list her work projects; the note was already sent, so only this public copy changes.
- Commit: a90a6c2.
  Undo: git revert a90a6c2.

### P13 (A 4.10): where cloud sessions get R

Provisional, agent's decision, for Amelia to confirm.

- Question: should the profile say which R cloud sessions run, as agent-config's cloud-environments document asks of repositories with R code?
- Answer: a profile line, worded as unconfirmed: "Cloud sessions are expected to get R from the environment's setup script once agent-config's R variant is in place (not confirmed here)."
  It makes no claim about CI runs.
- Why: the profile said which tests run but not where R comes from, and the root `TODO.md` shows sessions guessed; the setup script itself was not read.
- Commit: 142d0d6.
  Undo: git revert 142d0d6.

### P14 (C 4.2): opportunity cost on every payment

Provisional, agent's decision, for Amelia to confirm.
Review first: it adds a reading of opportunity cost that differs from Amelia's 2026-12-06 record.

- Question: the car-shopping README's decision record (Amelia, 2026-12-06) says "a cash purchase's opportunity cost", but the code applies opportunity cost to every payment; record the wider scope?
- Answer: her record is left as she gave it, and a separate sentence after it gives the session's reading that the code applies the opportunity cost to all payments, citing the README's "Totals and comparisons (2026-12-06)" paragraph under "Where it stands".
- Why: counting it only on cash would bias every comparison toward loans; the code has worked this way since 2026-12-06 and every test assumes it.
  No code change; the suite gave FAIL 0, WARN 0, PASS 554.
- Commit: 7b5d2e2.
  Undo: git revert 7b5d2e2.

### P15 (C 4.3): the outside-calculator amortization test

Provisional, agent's decision, for Amelia to confirm.

- Question: drop the car-shopping README's promise of an amortization test checked against an outside calculator?
- Answer: dropped; the v0 phase now lists "an amortization schedule derived by hand and checked two ways", and its status line says the loan cases rest on hand derivation checked two ways (cent-rounded schedule and closed form).
- Why: `fixtures/fixtures.md` records that Regulation Z's published samples cannot check a standard monthly amortization, and the sweep's report C found no other usable outside figure.
  No code change; the suite gave FAIL 0, WARN 0, PASS 554.
- Commit: c61020b.
  Undo: git revert c61020b.

### P16 (C 4.4): the CPO rate discount item

Provisional, agent's decision, for Amelia to confirm.

- Question: move the certified pre-owned rate discount item from "Research results to decide on" to the car-shopping build list in the root `TODO.md`?
- Answer: moved word for word, marked as moved.
- Why: Amelia asked to "offer as an option" if the discount was confirmed, and it was confirmed on 2026-12-09.
- Commit: 4e173f2.
  Undo: git revert 4e173f2.
