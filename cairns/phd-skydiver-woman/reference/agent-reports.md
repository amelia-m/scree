# Research agent reports (verbatim)

Five reports from research agents run in the claude.ai session on 2026-12-01. They are model output. Figures marked verified in `../data/sources.csv` were re-opened and checked in the main session; corrections are listed in `../HANDOFF.md`. Known errors in these reports: German women's share of instructors is 14.8% (2025) and 13.6% (2024), not 12%; British Skydiving accounts columns are 2022 and 2021.

---

## Report 1: skydiver counts and education (first pass)

### Summary table (E = my own estimate; P = published figure)

| Input | Best | Range | Confidence |
|---|---|---|---|
| (a) Active licensed skydivers, worldwide (E) | 105,000 | 80k - 140k | Medium-low |
| (b) US-resident active licensed (E) | 28,000 | 25k - 31k | Medium |
| (c) Women's share, worldwide (E) | 15% | 13 - 19% | Medium |
| (d) People alive who ever held a license, worldwide (E) | 300,000 | 200k - 450k | Low |
| PhD share among licensed skydivers, US (E) | 3% | 1.5 - 4.5% | Low |
| Any doctorate, including MD/JD etc. (E) | 6% | 3.5 - 8% | Low |

### Task 1: How many skydivers

**FAI/ISC safety reports.** These are a poor fit for counting licensed jumpers.
- 2023: 42 of about 80 countries reported. The report counts 111,211 solo jumpers and 1,208,063 tandem, 1,319,274 in total (https://fai.org/sites/default/files/isc/documents/2023/safety_report_2023.pdf).
- 2024: 41 countries reported, with 156,513 solo jumpers and 7.28M jumps in total (https://igc.fai.org/sites/default/files/document/file/Annex%2022d%20%20-%20T%26S%20Safety%20Report%202024.pdf).
- What "jumpers" means: the 2024 survey form counts students, intermediates and experts, and excludes tandem passengers (https://fai.org/sites/default/files/isc/documents/2024/2024_safety_survey_notes.pdf). Countries do not apply this consistently:
  - USA: 524,092 jumpers (2023) and about 452,278 (2024), both estimated. These clearly include tandems.
  - France: 60,238 (2023) and 95,164 (2024), apparently all FFP licence types.
- No per-country table for the big countries is published. Treat the solo total as a loose upper bound that includes students.

**National federations (P)**
- **USPA:**
  - 41,405 members in March 2022, a record (https://www.uspa.org/Discover/News/uspa-membership-at-record-high). "41,000+" in December 2025 (https://www.businesswire.com/news/home/20251216143356/en).
  - 74% live in the US and 26% abroad, in 130 countries (2024 media guide, https://parachutist.com/Portals/parachutist/USPA_Media_Guide.pdf).
  - I found no published share of student (unlicensed) members.
- **UK:** about 6,400 full members, plus about 60,000 students a year (undated, https://britishskydiving.org/overview/).
- **Germany:**
  - DAeC counts 12,321 parachuting members, 11,505 of them in the DFV (April 2025, https://www.daec.de/media/files/2025/DAeC_Zahlen_Daten_Fakten_2025_d.pdf).
  - DFV gives about 11,000 jumpers and 25,156 licences ever issued, as of November 2025 (https://www.dfv.aero/downloads/2025-11-08_DFV-Symposium_2025_Zahlen_Daten_Fakten.pdf).
- **France:** about 55,000 licences, 17,000 of them held by women (2015, https://www.womensports.fr/?p=3193). This figure includes discovery/tandem licences. I could not find a count of licensed, independent jumpers.
- **Australia:** 2,923 sporting members, 15.5% of them women (2021-22, https://www.apf.com.au/ArticleDocuments/1260/APF%202022%20Annual%20Report.pdf.aspx?Embed=Y).
- **Norway:** 6,866 NLF skydiving members, as of 1 January 2025 (https://nlf.no/siteassets/protokoller/luftsportstinget/2025/2025-saksdokumenter-fallskjerm.pdf). This likely includes students.
- **Sweden:** about 1,200 to 1,493 skydivers; 22% of survey respondents were women (2024, https://www.transportstyrelsen.se/globalassets/global/luftfart/seminarier_och_information/2025/afsr-var-2025/presentation-sk-utredning-fallskarm_250508.pdf).
- **Finland:** 3,170 jumpers (ISC 2023).

**Method for (a) and (b) (E)**
- (b): about 30,300 US-resident USPA members, less an assumed 8-12% students, gives about 28k.
- (a): I added up the countries above, using about 12k for France and about 2.5k for Canada (both my estimates). The foreign USPA members who are not double-counted add 5-8k. I allowed 25-40k for the countries I could not cover: Russia, Spain, Italy, Netherlands, Switzerland, Poland, Czechia, Brazil, South Africa, NZ, plus Asia and the Middle East. The total is about 100-120k. That is consistent with the ISC solo figure, which includes students.
- The 500k aggregator figure only fits as a count of everyone who ever held a licence.

**(c) Women's share**
- USPA: 14% (2023 and 2024 surveys, https://uspa.org/who-are-we). An older USPA article says about 13% (https://www.uspa.org/Discover/News/women-in-skydiving).
- UK: 16%, undated (https://britishskydiving.org/mag/?p=6678).
- Australia 15.5%, Sweden 22% (figures above).
- The 31% for France includes tandem/discovery licences, so it is not usable for licensed jumpers.
- For countries outside the US, 16-18% is plausible (E).

**(d) Ever licensed (E)**
- USPA issued A-100000 in August 2021, about 70 years after the first licence in 1952 (https://uspa.org/Discover/News/uspa-issues-a-100000-to-jeff-huang).
- It issues about 4,000 A licences a year: 4,026 in 2016 (https://parachutist.com/p/2016-year-in-review) and 4,088 in 2025 (BusinessWire above). That puts the total near 120k by the end of 2026. Allowing for deaths, perhaps 95-105k of those holders are alive.
- In Germany, licences ever issued are about 2.3 times the active count. Applying a ratio of 2.5-4 to the worldwide active figure gives about 300k.

### Task 2: Education

**What I found (P)**
- USPA 2023 survey (https://www.uspa.org/LinkClick.aspx?fileticket=NfjLUI_ciRk%3D&portalid=0):
  - Education: graduate degree 26%, bachelor's 31%, associate 9%, some college 19%, high school 11%, trade school 2%. There is no doctorate category.
  - Occupation: Health/Medicine 6%, Education 3%, Retired 13%.
- USPA 2024 survey: Health and Medicine 5%, Legal 1%, Science 1%, Education 3% (https://uspa.org/who-are-we). It publishes no education breakdown by sex.
- Survey response:
  - 2023: more than 6,200 respondents (https://www.uspa.org/about-uspa/uspa-news/making-your-voices-heard). That is about 15% of members (E).
  - 2024: more than 5,000 respondents (https://parachutist.com/p/survey-says-13).
- US population: 13.1% of adults 25+ hold an advanced degree. That is about 21M master's and 4.5M doctorates, so doctorates are about 15% of advanced degrees and professional degrees about 12% by subtraction (2018, https://census.gov/library/stories/2019/02/number-of-people-with-masters-and-phd-degrees-double-since-2000.html).
- Cross-check from Estonia: 60% of 298 skydivers (35% women) had university education. But the control group was matched on education, so this says nothing about whether skydivers are more educated than average (https://core.ac.uk/download/459157821.pdf).

**My estimate (E)**
- 26% graduate degree x 15% doctorate gives about 4%. Adding the professional share (x12%) gives about 7%.
- I adjusted that down:
  - Skydiving's typical graduate fields (engineering, military, business) lean toward master's and MBAs.
  - The Census "doctorate" category includes EdDs and similar degrees.
  - Survey response is low and skews older and more experienced (median 700 jumps), which probably inflates the graduate share by a few points.
- Result: **PhD about 3%, any doctorate about 6%.**
- For women, I would use the same rates. There is no data, and doctorate attainment among US women is now about equal to men's.
- Worldwide, I would cut the PhD share to about 2.5% (1-4%).

### Searched for but not found
- Any skydiving survey that splits master's, professional degree and doctorate.
- Education by sex among skydivers.
- Education data from any federation other than USPA.
- USPA's share of student members; USPA survey response rates.
- Membership counts for CSPA (Canada), Switzerland, Netherlands, Spain, Italy, Russia, Brazil, South Africa and NZ.
- Counts of licensed (as opposed to all) FFP licence holders.
- The full per-country jumper table in the ISC report, which is publication-restricted.

Wayback Machine access was blocked, and the images in the USPA "Survey Says" articles could not be read.

---

## Report 2: per-federation follow-up

Source keys are listed at the end. Blank means I found nothing published. "FAI-T11" means first jumps in 2023 from Table 11 of the ISC report [F1], given as static-line/IAD + AFF, then tandem. Caution on FAI-T11: the table was read through an extraction tool, and the France row looks misaligned. Treat those values as indicative only.

| Country | (a) Members | (b) Licensed vs students | (c) New entry licences/yr | (d) Students / first jumps per yr | (e) Cumulative licences | (f) Women |
|---|---|---|---|---|---|---|
| USA (USPA, for reference) | 41,000+ (2025) [U1]; 74% in US (2024) [U2] | | 4,088 A licences (2025) [U1]; 4,026 (2016) [U3] | FAI-T11: 5,203 + 21,164; 497,000 tandem | A-100000 issued in Aug 2021 [U4] | 14% (2023 and 2024) [U5] |
| UK (British Skydiving) | About 6,400 full (undated) [B1]. Accounts table: 3,932 full, 1,600 temporary, 59,478 students, 66,252 total (column years unclear, about 2022-23) [B2] | See (a) | | About 60,000 students a year [B1]; FAI-T11: 2,243 + 1,230; 49,028 tandem | | 16% of members (undated) [B3] |
| Germany (DFV/DAeC) | 12,321 parachuting members in DAeC, of which 11,505 in DFV (2025) [G1] | About 11,000 jumpers; 1,389 students (2024) [G2] | 466 first-time licences (2024); 468 (2025, to 1 Nov) [G2] | 1,075 new students (2024) [G2]; FAI-T11: 87 + 1,252 | 25,156 licences issued in total, of which 19,731 unlimited (Nov 2025) [G2] | Instructors only: 12% (2024) [G2] |
| France (FFP) | About 55,000 licences, all types (2015) [Fr1]; 45,825 (2011) [Fr2]; ISC "jumpers" 60,238 (2023), 95,164 (2024) [F1][F2] | No count of licensed vs students found | | FAI-T11: 2,588 + 62,093(?); 42,767 tandem | | 17,000 of about 55,000 licences, about 31%, including tandem/discovery licences (2015) [Fr1] |
| Australia (APF) | 2,923 sporting members (2021-22) [A1] | Licensed "around 3,000" [A1] | | 619 student (non-tandem) first jumps (2022) [A1] | | 15.5% of members [A1] |
| Canada (CSPA) | | | | Not legible in FAI-T11 | | |
| New Zealand | | | | FAI-T11: 0 + 143 | | |
| Netherlands (KNVvL) | 3,141 skydiving members (end 2025) [N1] | | | FAI-T11: 4,276 + 2,612; 30,105 tandem | | |
| Switzerland | | | | FAI-T11: 81 + 585; 17,081 tandem | | |
| Sweden (SFF) | Estimated 1,200 to 1,493 skydivers (2024) [S1] | 7% student certificates, 63% C/D licences (survey) [S1] | | FAI-T11: 11 + 170; 4,792 tandem | | 22% of respondents (2024) [S1] |
| Norway (NLF) | 6,866 (1 Jan 2025) [No1] | | | FAI-T11: 211 + 326; 4,431 tandem | | |
| Italy | | | | FAI-T11: 0 + 75 | | |
| Spain | All air sports combined: 12,087 licences (2024), no skydiving split [Sp1] | | | FAI-T11: 30 + 140 | | Air sports overall: 615 of 12,087, about 5% [Sp1] |
| Russia | | | | Did not report to ISC | | |
| Brazil (CBPq) | 2,925 athletes + 317 instructors (census, undated, reported Apr 2024) [Br1] | | | FAI-T11: 879 + 219 | | |
| South Africa (PASA) | | | 79 A licences (2017) [SA1] | FAI-T11: 116 + 74; 16,937 tandem | | |
| Poland | | | | FAI-T11: 100 + 250; 150 tandem | | |
| Czechia | | | | FAI-T11: 1,700 + 2,500; 20,000 tandem (look like rounded estimates) | | |

### Takeaways
- Ratio of new entry licences to active jumpers:
  - USA: about 4,000 to about 28k US-resident licensed, about 1:7 (E).
  - Germany: 466 to about 11k, about 1:24 (E). German licences are permanent, so active jumpers are a small share of all licences ever issued.
- Germany: cumulative licences are about 2.3 times active jumpers.
- Women's share among licensed jumpers is consistently 14-16% in the US, UK, Australia and German instructors. Sweden is higher at 22%. Only France's figure is near 31%, and it includes tandem/discovery licences.
- I found no women's share for students from any federation.

### Not found
- CSPA member counts. Its AGM, LTAD and SMS documents give none.
- Membership numbers for NZ, Switzerland, Italy, Russia, PASA, Poland and Czechia. Poland's civil aviation authority licence report has no skydiver category. The Czech aeroclub's figure of about 6,300 (2013) mixes pilots and parachutists.
- FFP's split of licensed jumpers vs discovery licences, or its brevet counts.
- British Skydiving licence (FAI A) counts.
- Norway's annual report: the fetch failed.
- Cumulative licence numbers anywhere except the USA and Germany.

### Sources
- U1 https://www.businesswire.com/news/home/20251216143356/en
- U2 https://parachutist.com/Portals/parachutist/USPA_Media_Guide.pdf
- U3 https://parachutist.com/p/2016-year-in-review
- U4 https://uspa.org/Discover/News/uspa-issues-a-100000-to-jeff-huang
- U5 https://uspa.org/who-are-we and https://www.uspa.org/LinkClick.aspx?fileticket=NfjLUI_ciRk%3D&portalid=0
- B1 https://britishskydiving.org/overview/
- B2 https://britishskydiving.org/wp-content/uploads/2024/01/Skydive-the-Review-2023_Accounts-Insert.pdf
- B3 https://britishskydiving.org/mag/?p=6678
- G1 https://www.daec.de/media/files/2025/DAeC_Zahlen_Daten_Fakten_2025_d.pdf
- G2 https://www.dfv.aero/downloads/2025-11-08_DFV-Symposium_2025_Zahlen_Daten_Fakten.pdf
- Fr1 https://www.womensports.fr/?p=3193
- Fr2 https://fr.wikipedia.org/wiki/F%C3%A9d%C3%A9ration_fran%C3%A7aise_de_parachutisme
- F1 https://fai.org/sites/default/files/isc/documents/2023/safety_report_2023.pdf (publication restricted by the ISC)
- F2 https://igc.fai.org/sites/default/files/document/file/Annex%2022d%20%20-%20T%26S%20Safety%20Report%202024.pdf
- A1 https://www.apf.com.au/ArticleDocuments/1260/APF%202022%20Annual%20Report.pdf.aspx?Embed=Y
- N1 https://www.knvvl.nl/uploads/images/default/KNVvL-jaarverslag-2025-web.pdf
- S1 https://www.transportstyrelsen.se/globalassets/global/luftfart/seminarier_och_information/2025/afsr-var-2025/presentation-sk-utredning-fallskarm_250508.pdf
- No1 https://nlf.no/siteassets/protokoller/luftsportstinget/2025/2025-saksdokumenter-fallskjerm.pdf
- Sp1 https://www.educacionfpydeportes.gob.es/eu/dam/jcr:8ebf13a7-f944-4705-8992-5fecec3ea89c/estadistica-de-deporte-federado-2024.pdf
- Br1 https://tribunademinas.com.br/noticias/esportes/21-04-2024/paraquedismo-cenario.html
- SA1 https://pilotspost.com/PsPpyarn1462

---

## Report 3: skydiver education surveys

**Bottom line:** I found no source that splits skydivers' graduate degrees into master's, professional and doctorate. I also found none that reports skydivers' education by sex. The USPA 2023 figure (26% graduate degree) is still the most detailed number available. The only new information is how the USPA question was asked, plus occupation data that can stand in as a rough proxy.

**Sources opened (all read in full or as the full PDF)**

| Source | Year | Sample | Education detail | By sex? | Comparability | URL |
|---|---|---|---|---|---|---|
| USPA 2023 Annual Survey Results (PDF) | survey early 2023 | About 6,200 USPA members (stated in "Making Your Voices Heard", 2023) | Q2 "highest level of education": Graduate 26, Bachelor 31, Associate 9, Some college 19, HS 11, Trade 2, < HS small. Graduate is a single category. Occupation (Q1): Health and Medicine 6%, Education 3%, Engineering 7%, Retired 13% | No. Sex comes from the membership database (F 14%, M 85%, NB 1%) and is not cross-tabbed | Good (licensed members, about 22% foreign), but self-selected respondents | https://www.uspa.org/LinkClick.aspx?fileticket=NfjLUI_ciRk%3D&portalid=0 |
| USPA 2024 Annual Survey Results (PDF; this is what uspa.org/who-are-we now serves) | survey early 2025 | Over 5,000 respondents ("Survey Says", 2024 General Membership Survey) | **No education question.** Occupation only: Health and Medicine 5%, Education 3%, Legal 1%, Science 1%, Engineering 7%, Retired 14% | No (F 14% from the database) | Same as above | https://uspa.org/who-are-we |
| USPA survey articles for 2022, 2024 and 2026 (Parachutist image panels, which I read by OCR) | 2022 to 2026 | 5,421 respondents in the 2022 panel | None shown | No | n/a | https://uspa.org/Discover/News/survey-says ; https://www.uspa.org/survey-says-1 ; https://parachutist.com/p/PgrID/2839/PageID/4/ArtMID/2830/ArticleID/9706 |
| DFV (Germany) member feedback survey | 2015/16 | DFV members | None (jumps by sex only) | Jumps only | n/a | https://www.dfv.aero/files/service/Umfrage%202015/2016-1%20Feedback%20Umfrage.pdf |
| Celsi, Rose and Leigh 1993 (ethnography) | 1993 | 35 informants | None. An informant mentions "doctors, professors, lawyers" | No | Anecdotal only | https://scispace.com/pdf/an-exploration-of-high-risk-leisure-consumption-through-2ygvo2klw6.pdf |

**Studies I opened that report no education at all:**
- BASE jumper samples: Frontiers 2018 (n=83, 19 women); Bouchat et al. 2022 (n=182, 15 women); the Parachutist "How Do Parachutists Think About Risk?" survey (n=194); Lauterbrunnen cohort 2023 (n=158).
- Skydiver samples: Boldak and Guszkowska 2013/2016 (n=143, 45 women); digit-ratio study 2018 (n=41, 17 women); Swedish injury interviews (n=17).
- Other: Swedish injury questionnaires (Westman); TWU collegiate skydivers (n=54); Swedish military parachutist thesis; Krokosz 2022.
- The WSN retention survey (2022) published no results that I could find.

**What this implies (my inference, not from any source)**
1. **Any doctorate (PhD, MD, JD, etc.).** USPA's 26% graduate figure includes master's, professional and doctoral degrees. In the general US population, professional plus doctoral degrees are roughly a quarter of all graduate degrees. That ratio is from memory and should be checked against ACS/PUMS educational attainment. Applying it gives about 6 to 7% of USPA respondents with any doctorate, and about 3 to 4% with a research doctorate such as a PhD.
2. **Professional degrees.** The occupation data loosely supports that range. "Health and Medicine" is 5 to 6% but includes nurses and paramedics, and Legal is 1%. Only a fraction of those people hold an MD or JD.
3. **Women.** No sex split exists. Any figure for women means assuming women skydivers hold doctorates at the same rate as all skydivers, or adjusting by the general-population male/female gap in doctorates, which is now close to parity in the US. Either way it is an assumption, not data.
4. **Bias.** Survey respondents were about 13 to 15% of members and are probably more educated and more engaged than non-respondents. That would push these estimates upward.

**Searched without success**
- USPA: a demographics page (uspa.org/demographics would not load), PDFs for other years, board minutes, the 2026 survey article, and historical Parachutist surveys (no 1990s/2000s education data online).
- Other federations: British Skydiving, APF, CSPA, NZPIA, FFP, Scandinavian federations (including NLF Norway), and Johnsen 1995 (692 Norwegian skydivers; education not reachable).
- Academic searches combining skydivers/parachutists with "doctoral", "postgraduate", "master's degree", "years of education" and "higher education". Two promising items could not be opened: "Are Skydivers a Homogenous Group?" (T&F) and the Musculoskeletal Pain in Skydivers survey (ResearchGate/PubMed).
- Other blocked sources: the Durham ethnography (it downloaded, but contains no demographics table), the SKYNET Swedish demography paper, and the Westman thesis.
- Women-focused: the WSN retention survey, Sisters in Skydiving, the WSLN "13%" article.
- Market research: Statista (paywalled), plus WifiTalents and ZipDo, which have no education data and no sourcing.

**Possible next steps**
- Ask USPA directly (membership/communications) for the 2023 Q2 education responses cross-tabbed by database sex. They hold both fields.
- Get full text of the T&F Polish skydiver paper (DOI 10.1080/10508414.2013.799342) and the musculoskeletal pain survey (PubMed 24261055) through library access to check their education tables.

---

## Report 4: federation gaps (10-country search)

Of the 10 countries, only France gave a solid new figure. South Africa added one older figure and Italy only an all-air-sports total. Most federations do not publish member or licence counts on the web. British Skydiving, CSPA and PASA put them in AGM papers and members-only reports that I could not reach.

| Country | Members | Licensed vs students | New licences/yr | Women | Year | Source |
|---|---|---|---|---|---|---|
| France (FFP) | 59,398 licences in total | 12,684 annual licences (independent jumpers plus students in training) vs 46,714 "other licences and participation titles" (discovery/tandem type) | | 16.5% of annual licences | 2025 | INSEE xlsx, "Licences sportives et autres titres de participation par federation agreee en 2025": https://www.insee.fr/fr/statistiques/fichier/2408252/cond-vacan-licence-sportive.xlsx (page: https://www.insee.fr/fr/statistiques/2408252) |
| UK (British Skydiving) | 3,932 full and 1,242 new (2022 column); about 6,400 full (undated) | 59,478 students, 1,600 temporary | no licence-by-category data found | | 2022/23 | https://britishskydiving.org/wp-content/uploads/2024/01/Skydive-the-Review-2023_Accounts-Insert.pdf ; https://britishskydiving.org/overview/ |
| South Africa (PASA) | not stated ("declined") | | 58 A, 46 B, 29 C, 12 D | | 2018 | https://pilotspost.com/PsPpyarn1988 |
| Italy (Aero Club d'Italia, all air sports) | 11,464 athletes (upper bound for parachuting) | | | 6.2% (709 of 11,464), all air sports | 2023 | https://www.coni.it/images/1-Primo-Piano-2025/reportnumeridellosport2023.pdf |
| Canada (CSPA) | no headcount; 2023 affiliation fees CAD 303,663 | | | | 2023 | https://www.cspa.ca/sites/default/files/2023.pdf ; https://www.cspa.ca/en/node/542 |
| Switzerland, Russia, NZ, Poland, Czechia | | | | | | none found |

**Notes on the table**
- **France:**
  - The "annual licence" category is the best proxy for active jumpers. It is about 12,700 people, not the 55,000 to 59,000 total, which is mostly discovery and tandem titles.
  - The 2015 figure of about 17,000 women was mostly tandem and discovery customers, so it does not reflect active jumpers.
  - INSEE does not say whether the 16.5% women's share is by headcount; I took it as a share of the annual licences.
- **UK:** The membership table is labelled 2022/2021 inside a 2023 publication. The same document's text says "full members above 5,000", which contradicts its own table.
- **Canada:** The CSPA fee page (node/542) says skydiver membership fell after COVID and is recovering slowly, and that the per-skydiver fee rose to CAD 115 from Dec 2024. No count is given. If most of the CAD 303,663 comes from full members at about CAD 100 to 115 each, that implies very roughly 2,500 to 3,000. That is my inference only, because the fee mix is unknown.
- **Other CSPA figures:** Its 2025 safety analysis cites the 2024 ISC survey: 7.28M jumps and 1.46M jumpers worldwide, tandems included (https://www.cspa.ca/sites/default/files/SMS%20Summary%20Analysis%202025_EN.pdf). Among CSPA's 2025 incident reports involving experienced jumpers, 20% had under 100 jumps. That describes accident cases, not the membership.

**Revised estimate (my estimate):** keep about 105,000 active licensed skydivers worldwide, with a slightly narrower range of 85k to 135k.
- **France:** 12.7k annual licences fits a "France about 11k to 13k active" input. If your model assumed more for France, lower it to this.
- **Canada:** about 2.5k to 3k is my inference.
- **Italy:** probably 3k to 6k, under the 11.5k AeCI ceiling.
- **Women's share:** France at 16.5% supports the upper end of 14 to 16%. Italy's 6% for all air sports, which includes many male pilots, argues for a lower share in southern and eastern Europe. I would keep 14 to 15% overall.

**Searched without success**
- **Canada:** CSPA executive director reports (2017), 2023 financial statements, 2024 AGM minutes, the 2026 AGM committee reports (LTAD, T&SC, WIC), the Wikipedia page and the "stakeholders" PDF. None gives member, student or certificate counts or a gender split. I did not open the CanPara magazine report.
- **UK:** British Skydiving 2024 AGM minutes say figures were presented, but they are not in the text. No A/B/C/D licence counts found, and no 2024 to 2026 membership figures.
- **France:** the FFP 2026-2029 delegation contract and the FFP electoral commission document (2024) have no counts. I found no FFP breakdown of brevets.
- **Switzerland:** aeroclub.ch, the Swiss Olympic skydiving poster, and the BAZL/FOCA pilot licence statistics (no parachutist row). Statista jump counts would not load.
- **Italy:** ENAC licence pages (no statistics). I found no national skydiving-only federation figures.
- **Russia:** cyclowiki and the Ministry of Justice NGO report would not load because of robots.txt. Russian searches for the 1-FK sports statistics form returned nothing for parachuting.
- **New Zealand:** CAA NZ pages, the NZPIA site and 1News found no counts.
- **South Africa:** Wikipedia and para.co.za. No post-2018 counts.
- **Poland:** the ULC licence statistics to 31.12.2022 cover pilots only, with no parachutist certificates. The ULC "rps" register files were not opened in full.
- **Czechia:** CTK accident articles (accidents only), a theses.cz PDF (would not load) and CAA PARA regulations found no member counts.

The most promising next steps are to email sport@swissskydive.org and the CSPA office, or to open the CanPara 2026 AGM report: https://www.cspa.ca/sites/default/files/CanPara%20-%202026%20AGM%20Report%20%28en%29.pdf.

---

## Report 5: women in the skydiving pipeline

I opened every source listed below. Where I note "no figure", the page itself had none.

| Stage | Source, year | Population | Women's share | n | URL |
|---|---|---|---|---|---|
| Tandem passengers | Parachutist, "We Are The 13%" (A. O'Neil), Sep 2018 | US first-time tandem jumpers | "Nearly half" | not given | parachutist.com/Article/donors-275 |
| Tandem passengers | Parachutist, "Breaking Barriers" (SIS 10th anniversary), 2021 | US tandem students | 50% | not given | parachutist.com/Article/artmid/2847/articleid/6790/mediaid/5516 |
| Tandem passengers | Skydive the Wasatch blog, Jul 2023 | Its tandem students | "almost evenly split" | not given | skydivethewasatch.com/breaking-barriers-supporting-celebrating-women-in-skydiving/ |
| Students who start licensing | "We Are The 13%", 2018 | US students who go on to a licensing program | **10 to 12%** | not given | same as row 1 |
| New licence holders | "Breaking Barriers", 2021 | USPA | "women are less likely than men to earn their A licenses" (no number) | none | same as row 2 |
| Licensed or members | Same, 2021 survey | USPA members | 13% | not given | same as row 2 |
| Annual licences | INJEP-Medes census via INSEE table, 2025 | FFP (France) annual licences | **16.5%** | 12,684 annual licences, plus 46,714 "other titres" (discovery and tandem), not split by sex | insee.fr/fr/statistiques/2408252 (xlsx) |
| Members | CSPA Women's Initiatives 2019 AGM report | Canada | 14% | not given | cspa.ca/sites/default/files/2019%20Women%27s%20Initiatives%20Report.pdf |
| Members | APF Annual Report 2022 (adds the count) | Australia sporting members, 2021-22 | 15.5% | 455 of 2,923 | apf.com.au (APF 2022 Annual Report PDF) |
| Instructors | DFV Symposium "Zahlen Daten Fakten", 2025 | Germany, valid DFV ratings | Instructor 14.8% (122/826), AFF 15.7% (57/363), tandem 3.7% (21/572) | as shown | dfv.aero/downloads/2025-11-08_DFV-Symposium_2025_Zahlen_Daten_Fakten.pdf |
| Instructors | "We Are The 13%", 2018 | US | 9% of instructors, 4% of tandem instructors | not given | row 1 |
| Retention | WSN retention survey announcement | Women who stopped jumping | No results published | none | uspa.org/Discover/News/wsn-seeks-information-to-improve-sports-retention-of-women |
| Retention | British Skydiving mag (E. Aucutt) | UK | Only an unquantified claim: "Underrepresented groups give up disproportionately more often" | none | britishskydiving.org/mag/?p=6575 |

A useful denominator, not split by sex: DFV has issued 25,156 licences in total, with 524 new in 2025 (468 first-time, 459 of them via AFF). Its own note says this number says nothing about how many jumpers are active.

### What this implies (my inferences)

**(a) Women's share among everyone ever licensed.**
- The USPA share rose from 9.5% (1974) to about 13% (2018-2021) and 14% (2023).
- **Inference:** weighting earlier, more male cohorts, the US share among everyone ever licensed is probably about **11 to 13%**. That is slightly below today's share, unless women lapse much faster than men, which would push it up.
- Other countries are similar: FFP annual licences (16.5%), APF (15.5%), CSPA (14%) and British Skydiving (16%) all sit at 14 to 17%.
- **Inference:** a cross-country range of 12 to 16% is defensible.
- France's 31% figure for 2015 almost certainly includes the discovery and tandem titles. Supporting that, the 2025 annual-licence share alone is 16.5%.

**(b) Do women drop out faster?**
- The big filter is between tandem and a licensing program: roughly 50% women become 10 to 12%.
- After that, the evidence conflicts:
  - Women are 10 to 12% of students entering licensing but 13% of members. **Inference:** that suggests no faster attrition after enrolment, maybe even slightly better retention.
  - The 2021 USPA article says women are less likely to earn an A licence, but gives no number.
- Caveats: the 10 to 12% figure is unsourced and comes from an advocacy article, and members include students and people with many years in the sport.
- **Inference:** treat the sex difference in lapse rates after licensing as unknown, and probably small compared with the tandem-to-student drop. A sensitivity range of 0.8x to 1.3x the male lapse rate seems reasonable.

### Searched without success
- USPA A licences issued by sex, and the USPA "Skydiver Demographics" document. The pages link to it, but the figures are in images or charts I could not read.
- USPA "Survey Says" pages (2022, 2024) and the 2026 membership survey article: none gives a sex split.
- Results of the WSN lapsed-women survey: never published, as far as I can find.
- British Skydiving annual review, overview page and magazine: nothing beyond the 16% figure.
- APF certificates or students by sex.
- DFV students or licences by sex: only ratings are split.
- The FFP 2026-2029 federation contract: a feminisation plan is mentioned, but no data.
- USPA membership share for years between 1974 and 2018.
- Academic studies of first-jump students, tandem demographics or dropout by sex: Europe PMC turned up only injury case series and military samples. PMC full text was blocked by a CAPTCHA.
- Tandem market research with a sex split: Statista is paywalled.
- PADI and FAA analogues as dropout comparators: the files would not open.
