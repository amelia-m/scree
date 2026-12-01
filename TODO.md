# TODO

Open threads for Scree, kept in full wording so nothing is lost between sessions.
Silence on an item means "not decided yet", not agreement or rejection. Only remove an item when Amelia resolves it or says to drop it.

Last updated: 2026-12-01

## Setup

- [ ] **First commit and push.** The skeleton files are in the local clone (`~/git/aam/scree`) but are uncommitted. Amelia to run `git status` (check only the Scree files are listed), then `git add .`, `git commit`, `git push -u origin main`. An agent must confirm with Amelia before pushing.
- [ ] **GitHub app access (optional).** The Claude GitHub integration used in the claude.ai session got `403 Resource not accessible by integration` both when creating the repo and when pushing to it. If Amelia wants Claude to push directly in future, she would need to grant the Claude GitHub app access to this repo (or all repos) in GitHub settings under Applications.
- [ ] **Repo visibility.** Amelia created `amelia-m/scree` herself; Claude suggested private as the safe default but did not see which she chose. Confirm, especially before linking it from the website.

## Naming and structure decisions still open

- [ ] **Marginalia's role.** Claude recommended Marginalia as the *writing layer* that runs alongside every stage (notes, reflections, what was learned, why something was abandoned), and the skeleton is built that way. Amelia wanted Marginalia included but has not confirmed this role. The alternatives discussed were: (a) Marginalia as the very first capture stage, Marginalia -> Scree -> Cairns -> Trails (raw scribbles later swept into the scree pile; downside: mixes book and mountain metaphors and makes four stages); (b) Marginalia as the umbrella name for the whole collection, with Scree/Cairns/Trails as internal stages (most polished for a public site, but the stage names lose the mountain on top).
- [ ] **Side Quests.** Amelia wanted Side Quests included. It was originally proposed as a kind for tools, but she felt tools she builds to solve problems "don't really feel adventurous enough to be 'quests'", so that kind became **Gear**. Options for Side Quests now: keep it as the friendly public label for the website's "fun" section, save it for a future third kind (something genuinely adventurous, like a bigger build for its own sake), or drop it. Not in the repo yet.
- [ ] **Website mapping.** Proposed: Trails become the projects page of the "fun" section on amelia-m.github.io, filterable by kind (Rabbit Holes, Gear); Marginalia feeds a notes or blog section. Not confirmed.

## Content

- [ ] **Car shopping cost comparer (cairn, `cairns/car-shopping/`).** Plan drafted 2026-12-01. Seven decisions are open in full wording under "Open threads" in that README: platform (static web page or Shinylive vs. a regular Shiny app), new-only vs. new and used in v1, leasing in or out, where APR defaults come from, depreciation defaults, which state(s) for taxes and fees, and whether it moves to its own repo when it becomes a trail.
- [ ] **AI attribution for Scree commits.** No project profile records whether commits here carry a `Co-Authored-By:` trailer. Agents leave it out until Amelia decides; offer to record the answer in `.agents/project-profile.md`.

- [ ] **Existing gear.** recode-studio and table-explorer were named as examples of Gear. Decide whether to add entries (or pointer entries linking to their own repos) to Scree, and at which stage (cairn or trail). Do not inspect those repos without asking Amelia first.
- [ ] **PhD x skydiving license x woman (first cairn).** Already underway. Next: pick the reference population and denominator, find base rates for each trait, model the dependence between traits rather than multiplying marginals, and decide whether it becomes a Marginalia write-up, a trail, or both. Claude offered to help with base rates and the dependency modeling.
