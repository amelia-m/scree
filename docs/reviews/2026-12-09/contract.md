# Task contract: review the whole Scree repository

Drafted: 2026-12-09  Updated: 2026-12-09  Version: v1.0 (small low-risk work: read-only, writes only new files in `_scratch/`; dispatched on show, per the global rule)
Drafted by: Claude Code (Claude Opus 5.5) with Amelia
Dispatch: 4 agents in parallel, one review dimension each; the dispatching session verifies and integrates
Request as given: "dispatch agents to review the entire project"

## Intent and scope
Find what is wrong, stale, inconsistent or missing in the Scree repository (`/home/user/scree`, branch `claude/laughing-lamport-3ddfyt`), so Amelia can fix it before the branch is merged into `main`.
Each finding says what is wrong, where (file and line), why it matters, the evidence, and a suggested fix; nothing is fixed by the agents.
Dimensions, one per agent:

- **A. Code correctness:** `cairns/car-shopping/R/`, `examples/`, and the engine against the decisions and research it claims to follow (README "Decisions", `research/2026-12-09-open-questions-answers.md`, `fixtures/fixtures.md`, the research notes).
  Bugs, wrong formulas, wrong or stale constants in `R/settings.R` and `R/nebraska.R` against their cited sources in the research notes, unhandled inputs, misleading comments.
- **B. Tests:** `cairns/car-shopping/tests/` and `fixtures/` (including `make_fixtures.py`), against the global testing rules quoted under Context.
  Tests that cannot fail, duplicates, behaviours with no test, expected values copied from the code under test, fixtures that disagree with their stated sources.
- **C. Documents and notes:** `README.md`, `TODO.md`, `ideas.md`, `docs/`, `templates/`, `cairns/car-shopping/README.md` and `research/`.
  Contradictions between files, statements made stale by later work or decisions, open items lost or duplicated, decisions recorded without Amelia's words and date, broken relative links, claims marked settled that the evidence does not settle.
- **D. Repository hygiene and rules:** `.agents/project-profile.md`, `.gitattributes`, `.gitignore`, `air.toml`, `docs/HANDOFF.md`, git history on this branch, and anything a public repository should not hold.
  Profile against practice (attribution trailers and commit identity on commits since 2026-12-02, pushes only to this branch), secrets or infrastructure identifiers or private details in any tracked file, files that should be ignored, formatting rules (em dashes, one sentence per line in Markdown, Air formatting).

## Non-goals
- Do not edit, create, move or delete any file in the repository, and do not run git commands that write (no commit, checkout, stash, fetch into refs, reset).
- `cairns/phd-skydiver-woman/` belongs to another session (Amelia, 2026-12-09: "Leave to its session"): agent D checks it only for secrets and private details, nobody reviews its content.
- No web fetching and no API calls; work from the repository.
- Do not decide anything: report and suggest.
- Stay in your dimension; one line per item under "For other reviewers" for anything you find in another's.
- Do not re-verify the research notes' citations against the web.

## Context
- Read first: `/home/user/scree/README.md`, `/home/user/scree/TODO.md`, `/home/user/scree/.agents/project-profile.md`, `/home/user/scree/cairns/car-shopping/README.md`.
- Today's date: 2026-12-09 (from the system).
- Tools in this environment: R 4.3.3 with testthat and jsonlite (`Rscript tests/run-tests.R` from `cairns/car-shopping/`; it should report 433 passing checks), Air 0.13.0 (`air format --check .` from the repo root), python3 (run with `-I`), git (read-only commands only).
- Global testing rules (Amelia's): a test must run the code and check what it does, never grep source text; one test per behaviour per layer, at most two layers; test the production code, never a copy of its logic; a test must be able to fail (no literal against literal, no "it ran"); a regression test names in its title the bug it pins; test data is made up.
- Global writing rules: no em dash character (U+2014) anywhere; Markdown prose one sentence per line; dates checked, never inferred.
- Commit rules for this branch: commits from 2026-12-02 on are authored and committed as `Claude <noreply@anthropic.com>` with `Co-Authored-By:` and `Claude-Session:` trailers; earlier commits are Amelia's.
- Read nothing outside `/home/user/scree`.

## Constraints
- Every finding cites file and line (or commit hash) and shows its evidence: the command and output, or the quoted text.
- Rank findings: important (wrong result, lost decision, exposure), minor, nit.
- Say plainly when a finding rests on inference rather than a check.
- Any scratch file goes in `/home/user/scree/_scratch/project-review/<letter>-scratch/`; list every file written there.
- Prose one sentence per line; no em dashes.

## Edge cases
- A constant whose source is only in a research note: check it against the note's quoted figure; if the note itself is uncertain, report that, do not guess.
- A statement that was true when written but is stale now: report it as stale, with what superseded it.
- A finding in another reviewer's dimension: one line under "For other reviewers", not a full finding.
- Nothing found in an area you checked: say what you checked, so silence is not mistaken for coverage.

## Output requirements
- One Markdown file per agent: `/home/user/scree/_scratch/project-review/2026-12-09-<letter>-<dimension>.md` (`a-code`, `b-tests`, `c-docs`, `d-hygiene`).
- Sections: Summary (counts by rank, the three most important findings); Findings (one subsection each: rank, file and line, what is wrong, why it matters, evidence, suggested fix); Checked and clean (what was checked and found fine); Deferred or not checked (full wording); For other reviewers; Files written.
- Final message: the file path, the summary, counts.

## Acceptance and evidence
- Each output file exists with its sections in order and no em dash characters (the integrating session greps).
- Every finding has file and line and evidence; the integrating session reproduces every finding ranked important and two others at random.
- "Checked and clean" names what was covered, so gaps are visible.
- The agent lists, in full wording: everything it deferred or could not check, with the check that would settle it; every file it wrote.

## Open assumptions
- None.

## Changes
- v1.0 2026-12-09: first version, dispatched.
