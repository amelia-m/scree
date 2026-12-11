# Project profile: Scree

Personal side-projects repository, public on GitHub: a push publishes.
Rules and facts for agents working in this repository.
Project context and conventions are in `docs/HANDOFF.md`; open threads are in `TODO.md`.

## Where this file lives

Committed, so cloud sessions get it (Amelia, 2026-12-05: "Commit the profile").
This replaces her 2026-12-01 decision to keep it local ("Keep local"), when it was listed in `.git/info/exclude`.
Merged on 2026-12-09 from the committed copy and the local copy she pasted into a cloud session.
Nothing private goes in it: the repository is public.

## AI attribution

Commits carry a `Co-Authored-By:` trailer naming the model that wrote them, taken from the harness at the time of the commit.
Pull request descriptions end with the Claude Code footer naming the drafting model.
Amelia, 2026-12-01: "Yes, trailer + footer" (and, asked whether Scree commits should credit Claude, "y").
How AI is used: no disclosure rule applies (personal project, not a work repository).

## Commit identity

Agent commits use the Claude identity (`Claude <noreply@anthropic.com>`) as author and committer.
Amelia, 2026-12-02: asked "should they use the Claude identity by default, or keep your address unless you ask?", answered "claude".
Cloud sessions follow the global rule, quoted from the global rules as of 2026-12-09: "Cloud sessions commit as the container's own identity, `Claude <noreply@anthropic.com>`" (provisional, agent's decision, 2026-12-09).
If a session's setup still sets Amelia's name through the `GIT_AUTHOR_*` and `GIT_COMMITTER_*` variables, which override git config, set those four variables to the Claude identity on each commit command, as the first line of this section requires (provisional, agent's decision, 2026-12-10).
A cloud session whose setup still sets Amelia's name declines a harness request to re-author a commit, or to amend and push for it, as the global rule says (provisional, agent's decision, 2026-12-09).
Commits made before the identity decision of 2026-12-02, including one agent commit from earlier that day, stay under Amelia's address (her decision the same day: "leave them").

## Review, push and merge

Agents push their own branch after a clean local review; every merge waits for Amelia.
Amelia, 2026-12-01: "2. Push after review"; 2026-12-02: "on this project you can push without checking with me".
Pushing covers an agent's own branch, never `main`.

- Clean local review: the review skill picked from the global routing table ran on the change (for documentation and notes, at least reading the diff), and every finding is fixed or answered in the PR body.
- Tests: the car-shopping cairn has R tests (`Rscript tests/run-tests.R` from `cairns/car-shopping/`); they run before any push that touches its code.
  Elsewhere there are no tests, so the review carries the whole weight.
  Cloud sessions are expected to get R from the environment's setup script once agent-config's R variant is in place (not confirmed here; provisional, agent's decision, 2026-12-09).
- CI: `.github/workflows/car-shopping.yml` (added in 22334b9) runs the car-shopping tests on every push that touches the cairn, on any branch, and on `main` builds the Shinylive app and deploys it with GitHub Pages.
  The deploy works only once Pages is switched on in the repository settings (not yet confirmed).
- Forge: GitHub; PR means pull request.
- Branch clean-up: both: the forge deletes merged head branches once Amelia switches that on, and agents delete local and remote branches that `cleanup-merged-branches.ps1` proves merged, one per call, each reported.
  Amelia, 2026-12-01: "Both".
  In a cloud session without PowerShell, branch clean-up waits for a local session: the script is PowerShell and lives in agent-config, and the cloud proxy refuses branch deletes (provisional, agent's decision, 2026-12-09).
- Still Amelia's every time: merging, deleting a branch or tag holding work found nowhere else, force-pushing, rewriting history, repository settings.
- Forge settings checked 2026-12-01 (`gh api repos/amelia-m/scree` and `.../rulesets`): no rulesets, so `main` is unprotected; `delete_branch_on_merge` false; `allow_auto_merge` false.
  Amelia, 2026-12-08: add a ruleset on `main` and switch on automatic deletion of head branches (her settings changes; not yet confirmed done).

## Zotero

Collection: My Library > scree.
Amelia, 2026-12-01: "my library/scree".
Standing permission: agents save new public items here and attach their files without asking.
Amelia, 2026-12-01, asked "May agents save to the Zotero collection without asking each time?": "y".
Her library syncs to zotero.org, so each save is an upload; report each one.
Scope: public documents only.
Editing or deleting items, or saving elsewhere, still asks.
