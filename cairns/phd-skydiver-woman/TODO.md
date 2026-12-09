# TODO: PhD x skydiving license x woman

Open threads for this cairn, in full wording. Silence on an item means "not decided yet". Only remove an item when Amelia resolves it or says to drop it.

Last updated: 2026-12-09

## Build (next Claude Code session)

- [ ] **Rebuild in R.** Pull 2024 ACS PUMS with `tidycensus::get_pums()` (needs Amelia's Census API key) or `ipumsr` (needs an IPUMS key); fall back to `data/acs2024_pums_prof_doct_25plus.csv`. Reproduce the occupation-based PhD classification from `reference/python/classify.py`, add an age breakdown and replicate-weight standard errors, and drive the model from `data/inputs.csv`. Check results against `data/expected_outputs.csv`.
- [ ] **Quarto report.** A short, fun report (Quarto, not R Markdown): funnel from all US adults to licensed women with a PhD, a scenario range chart, and a method and sources note. Must render fully and also run chunk by chunk.
- [ ] **Website.** Possibly add the report to the "fun" section of amelia-m.github.io. Check how the site repo is set up and ask Amelia before touching it.

## Outreach

- [ ] **TODO: draft a message to USPA** (membership/communications) introducing Amelia (PhD, UNL researcher, licensed USPA member) and expressing interest in the annual member survey: past results (2023 education answers cross-tabbed by sex from the membership database; how respondents compare with full membership on license level, age and sex, to gauge response bias) and future collections (e.g. separating master's, professional and doctoral degrees).
- [ ] **Federation counts by email.** Options from the research agent: open CSPA's CanPara 2026 AGM report (https://www.cspa.ca/sites/default/files/CanPara%20-%202026%20AGM%20Report%20%28en%29.pdf); email Swiss Skydive (sport@swissskydive.org) and the CSPA office for member and license counts.
  The CanPara option is settled: the 2026-12-03 citation check found it a "One-page report; holds no member counts." (`infographic.html`, update list).
  The email options stay open.

## Research gaps

- [ ] **Skydiver education by degree level or sex.** None found anywhere. Remaining options: the USPA cross-tab above; get full text of the Polish skydiver study (DOI 10.1080/10508414.2013.799342) and the skydiver musculoskeletal pain survey (PubMed 24261055) through library access to check for education tables.
- [ ] **Federation gaps.** Partly filled (France, Italy, South Africa, Canada fees). Still missing: Switzerland, Russia, New Zealand, Poland, Czechia membership; Canada headcount; British Skydiving license counts by category.
- [ ] **Women in the pipeline.** Partly answered (see HANDOFF.md). Still missing: USPA A licenses by sex (a "Skydiver Demographics" document exists but its figures are images), lapse rates by sex, results of the Women's Skydiving Network survey of women who stopped jumping, USPA women's share between 1974 and 2018.

## Repo housekeeping (waiting on Amelia)

- [x] **Commit this cairn folder.** Done: the `/repo-workflow-setup` session committed it on `main` as 412ba04 ("Add phd-skydiver-woman cairn work from another session", 2026-12-01 02:52 local) and gitignored the ACS extract in 571508c. Since pushed: both commits are on `origin/main`.
- [x] **Root `TODO.md` updates.** Part (1) was done by the `/repo-workflow-setup` session (first commit and push marked done). Part (2) was made afterwards in the working tree, uncommitted. Original note: Note drafted for Amelia to pass on: "In `TODO.md`: (1) the 'First commit and push' item looks resolved, since `git log` shows commit 6b19cd7 (34b9504 before the 2026-12-09 rewrite) and `main` matched `origin/main` when checked; please confirm with Amelia before removing it. (2) Update the 'PhD x skydiving license x woman (first cairn)' item to say the first estimate is done and the cairn's open threads now live in `cairns/phd-skydiver-woman/TODO.md`."
- [ ] **Markdown snapshot of the findings doc (optional).** The living doc is https://claude.ai/artifact/JXazcGotwzxGG5V1nuCggx. A snapshot could be exported from its Export menu and saved here as `findings.md` if Amelia wants one in the repo.

## Decide

- [ ] Whether this becomes a Marginalia write-up, a trail, or both (carried from the repo TODO).
