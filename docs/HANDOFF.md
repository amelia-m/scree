# Handoff: Scree

Context for a Claude Code session picking up this repo.
Written 2026-12-01 at the end of the claude.ai session where Scree was named and scaffolded; updated 2026-12-09.
Open items live in [`../TODO.md`](../TODO.md); this file explains what was decided and why.
Where this file and `.agents/project-profile.md` differ, the profile wins.

## What Scree is

A home for Amelia's side projects: mostly nerdy, fun, and often unfinished.
It is meant to work as a **pipeline**: a large collection of ideas, some promoted to proto-projects, and a few actually built out and followed up on.
Some outputs will eventually be posted on her website (amelia-m.github.io), probably feeding a "fun" section.
At first it is expected to hold mostly less-than-complete things, and that is fine.

## Decisions (confirmed by Amelia)

- **Name: Scree.**
  Scree is the loose rock that collects at the foot of a mountain: bits that break off the main work and pile up.
  It is also a stats pun (scree plot).
  It was chosen partly because it is honest about the mess.
- **Tagline: "thoughts, things, tools, and tangents".**
  Evolved from Amelia's "loose bits of thoughts and things" plus her addition of "tools and tangents".
  Tools map to Gear and tangents to Rabbit Holes.
- **Stages** (how far along an entry is):
  - **Scree**: a loose idea, one line in `ideas.md`.
    Most ideas stay here, by design.
  - **Cairn**: a proto-project, a folder in `cairns/`.
    Loose stones deliberately stacked into something small that marks a direction.
  - **Trail**: built out, maintained, followed up on, a folder in `trails/`.
    Trails are things that get followed, by Amelia and by others.
  - Amelia liked Scree and Cairns specifically.
    Trails was proposed with them and adopted in the skeleton.
- **Kinds** (what sort of thing an entry is; independent of stage):
  - **Rabbit Hole**: a random deep dive on something she found interesting.
    Example: the PhD x skydiving license x woman joint-probability project.
  - **Gear**: a tool built to solve a problem she stumbled across.
    Examples: recode-studio, table-explorer.
    Amelia rejected "Side Quest" for this because these tools "don't really feel adventurous enough to be 'quests'".

- **Marginalia** is the writing layer for any stage (`marginalia/`) (Amelia, 2026-12-09: "Writing layer (Recommended)").
- **Side Quests** is the public label for the website's "fun" section, not a kind in the repo (Amelia, 2026-12-09).

## Proposed but not yet confirmed

See `TODO.md` for full wording and alternatives.

- **Website mapping**: Trails as the projects page filterable by kind, Marginalia as notes.
- **Gear or Tools**: Amelia, 2026-12-09: "I think keep tools instead of gear for now. can revisit later maybe".
  Whether that renames the kind is not yet confirmed.

## Names considered along the way

For reference if any naming gets revisited.
Liked by Amelia: Side Quests, Rabbit Holes, Marginalia, Scree.
Also offered: Random Effects, Residuals, Outliers, Error Term, Wunderkammer, Bits & Bobs, The Junk Drawer, etc/, Yak Shaving, Nerd Snipes, Skunkworks, Jackalope, Tangents.
Alternatives offered for Gear: Kit, Jigs, Contraptions, Gizmos, Shims, Tools, Utilities.
Alternative stage sets: Sparks/Sketches/Builds, Seeds/Sprouts/Gardens, Marginalia/Drafts/Editions.

## Repo state

- GitHub: `amelia-m/scree`, created by Amelia on 2026-12-01; public (Amelia, 2026-12-01: "leave it").
- Local clone: on Amelia's machine, under her `git/aam` folder (full path removed 2026-12-09: it named her user account).
- The first commit was pushed 2026-12-01 (6b19cd7).
  The car-shopping cairn was developed on branch `claude/laughing-lamport-3ddfyt` in cloud sessions; that branch is merged into `main` (2026-12-09).

## Conventions for agents working here

- Every cairn or trail has a `README.md` with the YAML header from `templates/entry.md` (`title`, `stage`, `kind`, `started`, `updated`, `status`, `next`, `tags`, `links`).
- Promotion: idea line in `ideas.md` -> struck through and linked to `cairns/<slug>/` -> folder moved to `trails/<slug>/` with `stage` updated.
  Demotion back to scree is allowed, with a note on why.
- Generate dates (for example `date +%F`) rather than typing them.
- Keep `TODO.md` current, in full wording, and carry unaddressed items forward.
- Follow Amelia's global rules and `.agents/project-profile.md`: no em dashes anywhere; agents may push their own branches (the profile delegates this), but merging, force-pushing, repository settings, adding remotes and anything destructive wait for Amelia; ask before reading outside this repo (including recode-studio, table-explorer, or sibling folders in `~/git/aam`).
