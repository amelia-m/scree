---
title: PhD x skydiving license x woman
stage: cairn
kind: rabbit-hole
started: 2026-12-01
updated: 2026-12-09
status: First estimate done; interactive infographic in infographic.html, also published as an artifact.
next: Rebuild the estimate in R from ACS data and write a short Quarto report (see HANDOFF.md).
tags: [probability, base-rates, skydiving, acs, census]
links:
  repo:
  marginalia: []
  published:
---

# PhD x skydiving license x woman

## What sparked it

How rare is the combination of having a PhD, holding a skydiving license, and being a woman?

## The question

Estimate the joint probability (and the implied head count) of all three traits together, in the US and worldwide, counting both current license holders and everyone ever licensed, and for both PhDs only and any doctorate.

## Where it stands

A first estimate is done. Roughly 60 to 70 women in the US, and 210 to 250 worldwide, hold a PhD and a currently active skydiving license (about 1 in 4 million US adults). Counting any doctorate (MD, JD and so on), it is roughly 185 to 220 in the US and 600 to 710 worldwide.

The traits are far from independent: women are only 14 to 16% of licensed skydivers, while skydivers hold graduate degrees at about 1.4 to 1.6 times the general rate. ACS microdata also showed only about 60% of women in the Census "doctorate" category are likely PhDs.

- [`HANDOFF.md`](HANDOFF.md): method, findings, corrections and the plan for the R rebuild
- [`TODO.md`](TODO.md): open threads in full wording
- [`data/`](data/): model inputs, sources, expected outputs, ACS 2024 aggregates (the microdata extract is local only, gitignored)
- [`infographic.html`](infographic.html): interactive page of the estimates, with every source and its check status
- [`reference/`](reference/): Python scripts, occupation labels, research agent reports
- Living findings doc: [Women with a doctorate and a skydiving license](https://claude.ai/artifact/JXazcGotwzxGG5V1nuCggx)

## Open threads

See [`TODO.md`](TODO.md). In short: rebuild in R and write the Quarto report; draft a message to USPA about its member survey; fill research gaps on skydiver education and federation counts; decide whether this becomes a Marginalia write-up, a trail, or both.
