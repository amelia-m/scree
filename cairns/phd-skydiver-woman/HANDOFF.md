# Handoff: PhD x skydiving license x woman

Context for a Claude Code session picking up this cairn. Written 2026-12-01 at the end of a long claude.ai research session. Open threads are in [`TODO.md`](TODO.md) in full wording; this file explains what was found, decided and corrected, and what to build next.

The living version of the findings is a Claude doc: [Women with a doctorate and a skydiving license: estimates, findings and sources](https://claude.ai/artifact/JXazcGotwzxGG5V1nuCggx). It has the full tables and source links. If a Markdown snapshot is wanted in this repo, export it from the doc's Export menu. This file and the CSVs in `data/` carry everything needed to rebuild the estimate.

## Since 2026-12-01

Summarised 2026-12-09 from `git log` and the root `TODO.md`; the rest of this file is the 2026-12-01 handoff, with later fixes.

- An interactive infographic, `infographic.html`, was built and is also published as a public artifact; it was committed on 2026-12-08 in c4acd03.
- A citation check on 2026-12-03 re-read the page's references: 34 re-checked, 18 that the sites blocked from automated access (they need a check in a browser), and 5 dead links.
  Its statuses and corrections were recorded in the page and copied into `data/sources.csv` on 2026-12-09 (f8169c5).
- On 2026-12-04 the full ACS 2024 PUMS person file was downloaded (local only, not committed) and aggregated by `reference/python/aggregate_educ_occ.py` into `data/acs2024_educ_by_sex_age.csv` and `data/acs2024_occ_by_sex.csv`, committed in c4acd03.
- Also on 2026-12-04, sources on tradespeople and nondegree credentials were found; they were added to `data/sources.csv` on 2026-12-09 (44848f6), not yet to the page.
- A headless check on 2026-12-04 found low contrast on the pressed buttons in dark mode and on two occupation bars; the colours were changed on 2026-12-09 (ea0669a), and a tick overlap at 320px width is still open.
- Some sources were saved to Zotero (My Library > scree) on 2026-12-04 and 2026-12-08; the Zotero item in this cairn's [`TODO.md`](TODO.md) (moved there from the root `TODO.md` on 2026-12-09, and since done) has the list.
- The sweep's provisional decision P6 (050c8ac) renamed the k = 1.25 scenario label from `mild_over_response` (which it shared with k = 1.2) to `mild_over_response_125` in `data/expected_outputs.csv` and `reference/python/model_scenarios.py`, so anything keyed on the old label, such as a future R rebuild, must use the new one.
- The 2026-12-09 sweep fixed stale text in this file, `README.md` and `TODO.md` (2e8f968) and qualified the page's "four and a half times" heading as holding at the default setting (b9d9ff1).
- Open items: this cairn's `TODO.md`, which since 2026-12-09 also holds the "Skydiver infographic" items and "Save the skydiver sources to Zotero", moved from the root `TODO.md`.

## Goal for the next session

1. Rebuild the estimate in **R**: pull ACS data, reproduce the doctorate classification, and turn the model into a parameterized script driven by `data/inputs.csv`.
2. Check the R results against `data/expected_outputs.csv`.
3. Write a short, fun **Quarto** report (Amelia chose Quarto over R Markdown) that could go in the "fun" section of [amelia-m.github.io](https://amelia-m.github.io). Suggested visuals: a funnel from all US adults down to licensed women with a PhD; a range chart of the scenario estimates; a short method and sources note.
4. Do not touch the website repo without asking Amelia first, and check how it is set up before proposing anything.

## Headline estimates (most plausible band, survey response ratio 1.2 to 1.5)

| Definition | US, active license | World, active license | US, ever licensed | World, ever licensed |
| --- | --- | --- | --- | --- |
| Licensed women (base) | ~3,900 (14%) | ~15,750 (15%) | ~10,200 (12%) | ~42,000 (14%) |
| PhD + license + woman | ~58 to 70 | ~210 to 250 | ~150 to 180 | ~560 to 670 |
| Any doctorate + license + woman | ~185 to 220 | ~600 to 710 | ~480 to 580 | ~1,600 to 1,900 |
| Rate per adult, PhD | 1 in 3.8 to 4.5M | 1 in 23 to 27M | | |
| Rate per adult, any doctorate | 1 in 1.2 to 1.4M | 1 in 8 to 9.5M | | |

"Any doctorate" = Census doctorate (PhD, EdD, etc.) plus professional degrees (MD, JD, DDS, DVM, PharmD). "Ever licensed" = living people who ever earned a license, including lapsed members. Full scenario range (response ratio 0.67 to 2.0): US PhD ~46 to 106, US any doctorate ~146 to 337.

## The model

Count = licensed skydivers x women's share among them x doctorate rate among licensed women.

- **Independence fails.** Multiplying population rates (about 2% doctorate x 0.011% licensed, the model's 28,000 of 262 million, x 51% women: about 286 US women) overstates the answer several times. Women are only 14 to 16% of licensed jumpers.
- **Education boost.** USPA's 2023 member survey: 26% hold a graduate degree vs ~14% of US adults 25+ (1.9x). Respondents self-select, so the true share is modeled as `q / (q + k * (1 - q))`, where q = 0.26 and k = how much more often graduate-degree holders answer. Plausible k = 1.2 to 1.5, giving a boost of 1.36 to 1.62x. Outer scenarios k = 0.67 and 2.0. **k = 3.0 was dropped on purpose:** it implies skydivers are less educated than the general population (boost 0.75x), which contradicts the sport's cost, USPA's 66% college-degree figure and the occupation mix.
- **Base rates for US women 25+:** PhD ~1.1% (0.9 to 1.3%); any doctorate ~3.5% (CPS 3.2%, ACS 3.8%).
- **Doctorate rate among licensed women** = base rate x boost. Assumes the doctorate share of graduate degrees is the same among skydivers as in the population; no skydiving data separates doctorates.
- **World rates** = US rate x 0.9 (PhD) or x 0.8 (any doctorate), because professional doctorates are mostly a US category.
- **Denominators:** US adults 18+ ~262M; world adults 18+ ~5.7B.
  The 262M (`us_adults_18plus` in `data/inputs.csv`) has no source; the ACS 2024 PUMS aggregate `data/acs2024_educ_by_sex_age.csv` sums to 267,241,508 adults 18+ (summed 2026-12-09).
  Keep 262M until the R rebuild so the page and `data/expected_outputs.csv` agree, then switch to the ACS figure, which raises every "1 in N" by about 2% (provisional, agent's decision, 2026-12-09, sweep P7).

`reference/python/model_scenarios.py` implements exactly this and wrote `data/expected_outputs.csv` (56 rows: 7 scenarios x 4 populations x 2 degree definitions; the `central` scenario, k = 1.35, is the page's default).

## The ACS doctorate classification (the most important correction)

The Census "doctorate degree" category (ACS `SCHL = 24`) is self-reported and includes practice doctorates and misreported professional degrees. An early assumption that 75 to 80% are PhDs was wrong. Method used:

1. Downloaded the 2024 ACS 1-year national person file (`csv_pus.zip`, 600 MB) from https://www2.census.gov/programs-surveys/acs/data/pums/2024/1-Year/. IPUMS needs an account key and the Census API now needs a key, so direct download was the only option in the cloud session.
2. Kept people 25+ with `SCHL` 23 (professional) or 24 (doctorate): `data/acs2024_pums_prof_doct_25plus.csv`, 109,802 rows, columns `SERIALNO, SPORDER, PWGTP, SEX, AGEP, SCHL, OCCP, FOD1P, ESR`. Weighted totals for all adults 25+: 114,897,607 men and 121,036,505 women.
3. ACS field of degree (`FOD1P`) describes the **bachelor's** degree only, so occupation (`OCCP`, 2018 codes) was used to flag non-PhDs:
   - PROF (professional jobs reported as doctorate): 3090, 3100, 2100, 3010, 3250, 3000, 3040, 3050, 3120
   - PRACT (health practice doctorates): 3160, 3150, 3140, 3258, 3256, 3255, 3245
   - AMBIG (PhD vs EdD/PsyD/DMin): 0230, 2310, 2320, 1821, 1822, 1825, 2040
   - REST: everything else; NONE (no occupation code: last worked more than 5 years ago or never) allocated like those with one
4. Scenarios: AMBIG 30/50/70% non-PhD; REST 3/7/12% non-PhD.

| Occupation group, share of doctorate holders who worked in the last 5 years | Men | Women |
| --- | --- | --- |
| PROF | 16.9% | 18.2% |
| PRACT | 3.1% | 10.9% |
| AMBIG | 8.4% | 13.9% |
| REST | 71.5% | 56.9% |

**Result:** PhD share of the Census doctorate category is ~60% for women (54 to 65%), ~57% for women 25 to 54, and ~71% for men (66 to 75%). This lowered the US PhD estimates; the share change alone (from about 77.5% to 60%) is a cut of about 23% (an earlier "about 40%" could not be reproduced). Code: `reference/python/extract.py` and `classify.py`; occupation labels in `reference/acs2024_occp_labels.json`.

Ideas for the R rebuild: `tidycensus::get_pums()` with Amelia's Census API key (or `ipumsr` with an IPUMS key); add an age breakdown, since skydivers skew younger and younger doctorate holders are less often PhDs; use replicate weights for standard errors.

## Key data points

Full list with URLs and verification status: `data/sources.csv`. Model inputs with ranges: `data/inputs.csv`.

- USPA: 41,000+ members, 74% US residents; women 14% (2023, from membership records). 4,088 A licenses in 2025; 4,026 in 2016. A-100000 reported Aug 2021. **Amelia's own license, A-126055, was issued 2026-11-28**, implying ~4,900 A licenses a year since Aug 2021.
- Women in the pipeline: ~50% of US tandem passengers; 10 to 12% of students entering licensing (unsourced advocacy figure); 13 to 14% of licensed members; 9% of instructors, 4% of tandem instructors (2018). USPA was 9.5% women in 1974.
- Other federations: Germany ~11,000 jumpers, 466 first licenses (2024), 25,156 licenses ever issued; France 12,684 annual licences, 16.5% women (2025); UK 3,932 full members (2022); Australia 2,923 members, 15.6% women; Netherlands 3,141; Norway 6,866; Canada 14% women, no headcount. Switzerland, Russia, NZ, Poland and Czechia publish nothing usable.
- Student completion: Germany 1,075 new students vs 466 first licenses (~43%). US ~4,000 to 4,900 A licenses vs ~26,000 non-tandem first jumps (~15 to 19%, different units).
- No skydiving survey anywhere separates master's, professional and doctoral degrees or reports education by sex. USPA's 2024 survey dropped the education question.

## Corrections made during the session

- A Wikipedia Census table was misread as split by sex; its columns are cumulative attainment levels. Women's share of doctorate holders corrected from 40 to 42% to ~45%.
- PhD share of the Census doctorate category corrected from an assumed 75 to 80% to ~60% (women) using ACS microdata.
- A research agent reported German women as 12% of instructors; the source shows 14.8% (2025) and 13.6% (2024). British Skydiving accounts columns are 2022 and 2021.
- All agent-sourced figures were re-opened and checked on 2026-12-01 except those marked "no" in `data/sources.csv`. Verbatim agent reports: `reference/agent-reports.md`.

## Decisions and feedback from Amelia in this session

- Scope: estimates for the US and the world; for both PhD only and any doctorate (inclusive of MD, JD and similar); for current license holders and everyone ever licensed; plus rough prevalence of each trait on its own.
- She pointed out that skydivers hold graduate degrees at a higher rate than the general population, then asked to war-game whether educated members over- or under-respond to USPA's survey. The headline uses the band she asked about (response ratio 1.2 to 1.5) with prevalence and counts for it.
- She asked to drop the ratio 3.0 scenario from the comparison, with a note explaining why. Done.
- She flagged the 75 to 80% PhD-share assumption as weak. The ACS microdata check confirmed it and replaced it with ~60% for women.
- She supplied her own license number, A-126055, issued 2026-11-28, as a better cumulative count than the 2021 A-100000 milestone.
- She agreed that many people who start skydiving never join USPA; the license is the cutoff, so student dropout does not change the count.
- She asked for research agents for: better skydiver counts and education data; per-federation data; skydiver surveys with doctorate or sex detail; federation gaps; women's share among students and lapsed holders. All five reports are in `reference/agent-reports.md`, and every figure used was checked in the main session.
- She asked for all sources and findings to be logged (the Claude doc linked above), then for this handoff bundle.
- Bundle choices: put it in this Scree cairn; Quarto for the report; include the ACS extract as a fallback; **do not commit anything yet**. Files were first written to the working tree only; the `/repo-workflow-setup` session then committed them on `main` as 412ba04 and gitignored the ACS extract (571508c); both IDs are from after the 2026-12-09 history rewrite, and both are on `origin/main`. Another agent was running `/repo-workflow-setup` in the repo at the same time, so no root files were edited and no git commands were run after the first look.
- She wants a message to USPA drafted later (see `TODO.md`).

## Conventions for this work

- No em dashes anywhere (code, comments, report text, commit messages).
- R scripts and Quarto documents must run both interactively (line by line, chunk by chunk) and via a full render or `Rscript`. Amelia's interactive sessions load `conflicted` at startup, so namespace calls or set `conflicts_prefer()`.
- Generate dates in code; never type them.
- Ask before reading outside this repo.
  Commits and pushes follow `.agents/project-profile.md` (agents push their own branch after a clean local review); merging, republishing the infographic and anything else outward-facing wait for Amelia.

## Files in this cairn

| Path | What it is |
| --- | --- |
| `README.md` | Entry header and summary |
| `HANDOFF.md` | This file |
| `TODO.md` | Open threads in full wording |
| `infographic.html` | Interactive page of the estimates with references; also published as a public artifact |
| `data/inputs.csv` | Model inputs with value, low, high, status, source |
| `data/sources.csv` | Every source, the figure it supports, verification status |
| `data/expected_outputs.csv` | Scenario outputs to check the R rebuild against |
| `data/acs2024_educ_by_sex_age.csv` | ACS 2024 PUMS, adults 18+, weighted education level by sex and age band |
| `data/acs2024_occ_by_sex.csv` | ACS 2024 PUMS, employed adults, weighted occupation group by sex |
| `data/acs2024_pums_prof_doct_25plus.csv` | ACS 2024 extract, fallback if the R session cannot pull data (4.5 MB). **Local only:** gitignored, so a fresh clone will not have it; regenerate with `reference/python/extract.py` or pull with tidycensus |
| `reference/python/` | `extract.py`, `classify.py`, `model_scenarios.py`, `aggregate_educ_occ.py` (education and occupation aggregates from the full PUMS zip) |
| `reference/acs2024_occp_labels.json` | ACS 2018-based occupation code labels |
| `reference/agent-reports.md` | Verbatim research agent reports |
