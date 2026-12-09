# Scree

*thoughts, things, tools, and tangents*

Scree is the pile of loose rock that collects at the foot of a mountain: the bits that break off the main work and accumulate over time.
This repo is where my side projects live, from half-formed ideas to finished tools.

Most of what lands here is supposed to stay scree.
That is the point.

## Stages

Every entry has a **stage**, which says how far along it is.

| Stage | What it means | Where it lives |
|---|---|---|
| **Scree** | A loose idea. Low bar, anything goes. | One line in [`ideas.md`](ideas.md) |
| **Cairn** | A proto-project. Picked out of the pile and deliberately stacked into something small and rough that marks a direction. | A folder in [`cairns/`](cairns/) |
| **Trail** | Built out, maintained, and followed up on. Something others can follow too. | A folder in [`trails/`](trails/) |

Promotion is the whole pipeline: pick a stone out of the scree, stack it into a cairn, and maybe one day build a trail.
Demotion is fine too.
A cairn that stalls can go back to being scree with a note on why.

## Kinds

Every entry also has a **kind**, which says what sort of thing it is.
Kind and stage are independent.

- **Rabbit Hole**: a curiosity-driven deep dive into something I found interesting.
  May never produce a deliverable.
- **Gear**: a tool built to solve a problem I stumbled across.
  Practical stuff that makes the actual work go smoother.

## Marginalia

[`marginalia/`](marginalia/) holds writing *about* the work: notes, reflections, what I learned, and why something got abandoned.
Marginalia can attach to an entry at any stage, including ideas that never leave the scree.

## Layout

```
scree/
  README.md
  TODO.md           # open threads, in full wording
  ideas.md          # the scree pile: one line per idea
  air.toml          # R formatting (Air)
  .agents/
    project-profile.md  # rules for agents working here
  .github/
    workflows/      # car-shopping tests and Pages deploy
    pages/          # index page of the Pages site
  docs/
    HANDOFF.md      # decisions and context for agents picking this up
    reviews/        # dated repository reviews
    agent-config-notes/  # notes carried to agent-config
  cairns/           # proto-projects, one folder each
  trails/           # built-out projects, one folder each
  marginalia/       # notes and write-ups, any stage
  templates/
    entry.md        # header template for new cairns and trails
```

## Adding things

1. **New idea**: add a line to `ideas.md`.
   Tag it with a kind if it's obvious.
2. **Promote to cairn**: create `cairns/<slug>/README.md` from `templates/entry.md`, set `stage: cairn`, and strike the line in `ideas.md` (or link it to the new folder).
3. **Promote to trail**: move the folder from `cairns/` to `trails/` and update `stage: trail`.
4. **Write about it**: add a dated note in `marginalia/` and link it from the entry's header.

## On the website

Trails are candidates for the "fun" section of [amelia-m.github.io](https://amelia-m.github.io), perhaps filterable by kind (not decided yet).
Marginalia can feed a notes section.
