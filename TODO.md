# TODO

Open threads for Scree, kept in full wording so nothing is lost between sessions.
Silence on an item means "not decided yet", not agreement or rejection. Only remove an item when Amelia resolves it or says to drop it.

Last updated: 2026-12-01

## Setup

- [x] **First commit and push.** Done: on 2026-12-01 local `main` and `git ls-remote origin refs/heads/main` both gave the same commit, 34b9504.
- [ ] **GitHub app access (optional).** The Claude GitHub integration used in the claude.ai session got `403 Resource not accessible by integration` both when creating the repo and when pushing to it. If Amelia wants Claude to push directly in future, she would need to grant the Claude GitHub app access to this repo (or all repos) in GitHub settings under Applications.
- [x] **Repo visibility.** Resolved: stays public. Amelia, 2026-12-01, asked whether to change it: "leave it". Amelia created `amelia-m/scree` herself; Claude suggested private as the safe default but did not see which she chose. Confirm, especially before linking it from the website.
  On 2026-12-01 `gh api repos/amelia-m/scree` reported it as public. Amelia to confirm that public is what she wants: under level 2, every push an agent makes is published.
- [ ] **Protect `main` with a ruleset (Amelia's settings change).** Scree has no rulesets (checked 2026-12-01 by `gh api .../rulesets`), so nothing stops a direct push to `main` or a force-push. Level 2 lets agents push only their own branches, but nothing enforces that. Suggested: a ruleset on the default branch with no bypass actors and the rules `deletion`, `non_fast_forward` and `pull_request` (Settings > Rules > Rulesets).
- [ ] **Switch on "Automatically delete head branches" (Amelia's settings change).** You chose "Both" for branch clean-up, but `delete_branch_on_merge` is false (checked 2026-12-01). The switch is in Settings > General > Pull Requests.
- [ ] **Automatic Copilot code review.** This is an account setting (https://github.com/settings/copilot/code_review). Amelia to confirm it is off so pull requests here do not use up the review quota.
- [ ] **Cloud sessions.** Will scree be used in Claude Code cloud sessions? If so, check that the environment has agent-config's setup script and allowed domains. Note that `.agents/project-profile.md` and `CLAUDE.md` are kept local, so a cloud clone would not have them.
  Amelia, 2026-12-01: "maybe". Before the first cloud session, decide whether to commit the agent files (profile, `CLAUDE.md`, root `AGENTS.md` pointer) so the cloud clone gets the level-2 and attribution rules, or to keep them local and accept that a cloud session works without them.
- [x] **Zotero standing permission.** Amelia, 2026-12-01: "y". Agents may save new public items to My Library > scree and attach their files without asking; this is recorded in the local project profile.

## Naming and structure decisions still open

- [ ] **Marginalia's role.** Claude recommended Marginalia as the *writing layer* that runs alongside every stage (notes, reflections, what was learned, why something was abandoned), and the skeleton is built that way. Amelia wanted Marginalia included but has not confirmed this role. The alternatives discussed were: (a) Marginalia as the very first capture stage, Marginalia -> Scree -> Cairns -> Trails (raw scribbles later swept into the scree pile; downside: mixes book and mountain metaphors and makes four stages); (b) Marginalia as the umbrella name for the whole collection, with Scree/Cairns/Trails as internal stages (most polished for a public site, but the stage names lose the mountain on top).
- [ ] **Side Quests.** Amelia wanted Side Quests included. It was originally proposed as a kind for tools, but she felt tools she builds to solve problems "don't really feel adventurous enough to be 'quests'", so that kind became **Gear**. Options for Side Quests now: keep it as the friendly public label for the website's "fun" section, save it for a future third kind (something genuinely adventurous, like a bigger build for its own sake), or drop it. Not in the repo yet.
- [ ] **Website mapping.** Proposed: Trails become the projects page of the "fun" section on amelia-m.github.io, filterable by kind (Rabbit Holes, Gear); Marginalia feeds a notes or blog section. Not confirmed.

## Content

- [ ] **Existing gear.** recode-studio and table-explorer were named as examples of Gear. Decide whether to add entries (or pointer entries linking to their own repos) to Scree, and at which stage (cairn or trail). Do not inspect those repos without asking Amelia first.
- [ ] **PhD x skydiving license x woman (first cairn).** Already underway. Next: pick the reference population and denominator, find base rates for each trait, model the dependence between traits rather than multiplying marginals, and decide whether it becomes a Marginalia write-up, a trail, or both. Claude offered to help with base rates and the dependency modeling.
