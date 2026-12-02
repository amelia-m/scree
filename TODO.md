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

- [ ] **Car shopping cost comparer (cairn, `cairns/car-shopping/`).** Plan drafted and scope decided 2026-12-01 (new and used, leasing in, all three rate-default options, automated depreciation with hand-entry fallback, Nebraska first). Background research done 2026-12-01 (five notes in `cairns/car-shopping/research/`, spot-checked). 35 decisions are open in full wording under "Open threads" in that README, grouped as platform and accounts (4), financing (7), leasing (5), Nebraska (7), depreciation (6), running costs (5) and repo (1); the most pressing is the platform choice, which the research ties to which data feeds need keys. Each research note's "Unverified" section also lists claims still to check.
- [ ] **Unverified commits d506572 and 34bf4b2.** A stop hook flags these Scree commits as ones GitHub shows "Unverified", because they are under Amelia's address and unsigned, and asks for an amend to the Claude identity. Not done: amending needs Amelia's yes, and d506572 is already pushed, so rewriting it would also need a force-push. Amelia to decide whether to leave them (harmless) or rewrite them.
- [ ] **Keyless and demo-key API calls: carry the rule to agent-config.** On 2026-12-01 a research agent made two calls to the EIA API with the public `DEMO_KEY`, against a contract that said no API keys. Amelia decided 2026-12-02: "I think limited calls to no acct/emo apis should be fine though". A note proposing wording for agent-config's task-contract skill (with three open points: a call limit, which projects it covers, and where the rule lives) is drafted at `docs/agent-config-notes/2026-12-02-agent-config-keyless-apis.md`. Amelia to carry it to agent-config; this session cannot reach that repository.

- [ ] **Existing gear.** recode-studio and table-explorer were named as examples of Gear. Decide whether to add entries (or pointer entries linking to their own repos) to Scree, and at which stage (cairn or trail). Do not inspect those repos without asking Amelia first.
- [ ] **PhD x skydiving license x woman (first cairn).** Already underway. Next: pick the reference population and denominator, find base rates for each trait, model the dependence between traits rather than multiplying marginals, and decide whether it becomes a Marginalia write-up, a trail, or both. Claude offered to help with base rates and the dependency modeling.
