# Research B: certified pre-owned discount, hosting options, lease features

Written 2026-12-09 by Agent B (Claude Code, Claude Opus 5.5) under the task contract "car-shopping first pass after the 2026-12-09 answers", v1.0.
A first pass for Amelia to confirm; every recommendation below is the agent's, not hers.
Paths are relative to `cairns/car-shopping/` unless they start with `/`.
All pages were read on 2026-12-09.
"Raw" means the wording was read from the downloaded page or PDF text (curl, then tag stripping or `pdftotext`); "search summary" means it comes only from a WebSearch result summary and is unconfirmed.
Scratch files (download scripts, size measurements, downloaded pages) are under `/home/user/scree/_scratch/agents/b/`.
The downloads and scripts named here stayed in the session's scratch folder and were not committed, so they are not in this repository.

## Question

Three parts, from `research/2026-12-09-open-questions-answers.md`:

1. CPO: "See if you can confirm the cpo discount and if so offer as an option".
2. Hosting: "Unresearched hosting options: Research now": self-hosted Shiny Server, other static and proxy hosts, JavaScript chart libraries and their sizes (gaps listed in `research/2026-12-02-platform-memo.md`, "Deferred and open questions").
3. Lease extras: "Research them first": early termination, security deposits, open-end leases, lease transfers, excess wear, and how each could be modelled (gaps listed in `research/2026-12-01-leasing.md`, "Deferred and open questions").

## Findings

### 1. Certified pre-owned rate discount

- **Not confirmed from the lender's own page.**
  Columbia Credit Union's site answered HTTP 429 again today, for two URLs not tried before: its auto loans page (`https://www.columbiacu.org/auto-loans/`) and its rate sheet dated 2026-05-15 (`https://www.columbiacu.org/wp-content/uploads/Vehicle_Loans_05.15.2026.pdf`).
  Per the blocked-fetch rule I stopped there; the URL that answered 429 on 2026-12-02 was not refetched.
- **Two independent search summaries now report it** (unconfirmed):
  one quotes the 2025-09-15 rate sheet ("Certified Pre-Owned (CPO) vehicles purchased at a dealership of the same brand are eligible for a 0.25% discount", search summary of `https://www.columbiacu.org/wp-content/uploads/Vehicle-Loans_09.15.2025.pdf`);
  the other says the 2026-05-15 sheet and the auto loans page say the same, and that the May 2026 sheet also lists a hybrid or electric "Alternative Fuel Program" discount of 0.25% or 0.50% APR (search summary of the two URLs above).
  So the discount probably exists at this one credit union, conditioned on buying the CPO car at a same-brand dealership; that is an inference from two summaries, not a reading of the page.
- **Two more lenders opened, neither has a CPO category** (raw):
  Truliant FCU's rate page ("All rates effective as of 12/8/2026", `https://www.truliantfcu.org/rates/used-auto-loans`) and RiverMark CU's auto rate page (dated 2026-12-08 12:20, `https://www.rivermarkcu.org/rates/loans/auto`) contain neither "certified" nor "CPO".
  With the six lenders in `research/2026-12-02-verify-financing-leasing.md` (F1), that is eight lender pages opened with no CPO rate category.
- **Other 0.25% discounts found are not CPO discounts** (search summary only): Truliant (credit score and loan-to-value), Associated CU (its Enterprise Car Sales program), Certified Federal CU (automatic payments, direct deposit), Members CU (educators).
- **Captive CPO promotions** remain the real CPO rate advantage (Mazda 3.9% example in `research/2026-12-01-financing.md`, Finding 2).
  A search summary of an autoloanrate.com page says manufacturer CPO promotions "beat regular used APRs by 1-2 points"; not opened, unconfirmed.
  Cars.com's article on CPO loan rates answered 403 (`https://www.cars.com/articles/can-a-cpo-car-help-you-get-a-better-auto-loan-rate-465332/`); not retried.

### 2. Hosting options not covered by the platform memo

#### 2a. Self-hosted Shiny Server (open source)

From Posit's admin guide (`https://docs.posit.co/shiny-server/`, which `https://posit.co/download/shiny-server/` now redirects to; raw, guide version 1.5.24):

- "Shiny Server is currently only supported on the Linux operating system with the following distributions: Red Hat Enterprise Linux 8 and higher Ubuntu 22.04 and higher (LTS releases only) SUSE Linux Enterprise Server 15 SP7", and "We currently only support the x86-64 architecture."
- "Root privileges will be required both in the installation process and also at runtime."
- "The Shiny Server installer does not include R or the Shiny R package."
- The guide's table of contents marks authentication, "SSL", admin, health check and licensing sections "PRO".
  So the open-source server serves plain HTTP; HTTPS needs a reverse proxy in front (nginx, Caddy or similar).
  That last step is an inference from the "PRO" markers; the guide was not read for a proxy recipe.
- The guide's own pages are headed "Shiny Server Pro Admin Guide", although Posit no longer sells Shiny Server Pro as far as I know (memory, not checked).

Where it could run, with prices read today (raw):

- **Oracle Cloud Always Free** (`https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm`): two "VM.Standard.E2.1.Micro" instances (AMD, so x86-64) with "1/8th of an OCPU" and "Memory: 1 GB", up to "50 Mbps"; Arm "Ampere A1" capacity "equivalent to 2 OCPUs and 12 GB of memory".
  The Arm instances are not a supported Shiny Server architecture; the x86 micro instance has 1 GB, which may be tight for R plus Shiny (assumption, not tested).
  Oracle's page also describes reclaiming idle Always Free instances when CPU, network and memory use are under 20% at the 95th percentile, which a rarely used personal app could meet.
- **DigitalOcean droplets** (`https://www.digitalocean.com/pricing/droplets`): $4.00 a month for 512 MiB, 1 vCPU, 500 GiB transfer; $6.00 a month for 1 GiB, 1 vCPU, 1,000 GiB transfer.
- **Hetzner Cloud** (`https://www.hetzner.com/cloud/`): "Cost-Optimized" from €5.99 a month and "Regular Performance" from €5.49 a month, excluding VAT; the page also showed one shared-resources plan as "Currently not available".
  Server sizes behind those prices were not read.
- **ShinyProxy** (`https://www.shinyproxy.io/`), an alternative server: "100% open source, released under the Apache License version 2.0", a Java (Spring Boot) application that runs each app in a Docker container; it needs the same kind of Linux host plus Docker.
- **Hugging Face Spaces** (`https://huggingface.co/docs/hub/spaces-overview`): "Static Spaces are free for everyone", but "Gradio and Docker Spaces run on compute and require a paid plan to create: PRO for personal accounts"; CPU Basic hardware is "2 vCPU 16 GB FREE" once allowed.
  So a server-side Shiny app there needs a paid account; a static Shinylive export could go in a free static Space.

What self-hosting adds over Posit's hosted options (`research/2026-12-02-platform-memo.md`, section 4): no per-hour limits and a secret can live on the server, at the price of a machine to patch, a TLS proxy to run, an account with a cloud provider, and $0 (Oracle, with the caveats above) to about $6 a month.

#### 2b. Other static hosts (for a Shinylive export or a JavaScript page)

All raw unless marked.

| Host | Free-tier limits read today | Notes for this app |
|---|---|---|
| GitHub Pages (memo baseline) | 1 GB site, soft 100 GB a month bandwidth | Already in the memo; Scree is public. |
| Cloudflare Pages (`https://developers.cloudflare.com/pages/platform/limits/`, "Last updated Nov 28, 2026") | 500 builds a month, 20-minute build timeout, "up to 20,000 files on the Free plan", "The maximum file size for a single Cloudflare Pages site asset is 25 MiB" | The largest Shinylive files measured in the memo (`R.wasm` 12.4 MB; stringi 14.08 MB, only with plotly) fit under 25 MiB. Bandwidth wording not read. Needs a Cloudflare account. |
| Netlify (`https://www.netlify.com/pricing/`) | Free plan "300 credit limit" a month; bandwidth costs "20 credits per GB", production deploys "15 credits each", web requests "2 credits per 10k requests" | Credits cap bandwidth at about 15 GB a month with nothing else spent (arithmetic). At the memo's rough 35 to 50 MB first Shinylive visit, that is about 300 to 430 uncached first visits a month, fewer after deploys. Personal plan $9 a month with 1,000 credits. |
| Vercel Hobby (`https://vercel.com/docs/plans/hobby`, `https://vercel.com/docs/limits/fair-use-guidelines`) | "The Hobby plan is free"; "Fast Data Transfer First 100 GB"; "Function Invocations First 1,000,000"; a Hobby team over its limits can be paused and "doesn't resume on its own" | Whether Hobby is limited to non-commercial use was not found on these two pages (I recall it is; not checked). |
| GitLab Pages (`https://docs.gitlab.com/user/gitlab_com/`) | "Maximum site size 1 GB", custom domains and TLS supported | Needs a GitLab.com project; bandwidth not stated on this page. |
| Codeberg Pages (`https://docs.codeberg.org/codeberg-pages/`) | No limits found on the page | The page warns it "has recently migrated from the legacy v2 codebase to the newer git-pages codebase". |
| Hugging Face static Space | Free (see 2a) | Needs a Hugging Face account. |

None of these beats GitHub Pages on cost or limits for this app; GitHub Pages also needs no new account.

#### 2c. Other proxy hosts (for a MarketCheck or FRED call without exposing a key)

The memo covered Cloudflare Workers (100,000 requests a day free).

- **Deno Deploy** (`https://deno.com/deploy/pricing`, raw): Free "$0 /month For personal use and smaller projects"; 1M requests a month, 20 GiB egress, 10 hours of active CPU, 150 GiB-hours of memory, 5 custom domains.
- **Vercel Functions**: included in Hobby, "First 1,000,000" invocations (raw, fair-use page above).
- **Netlify Functions**: paid from the same 300 free credits, "Compute (Functions, Agent Runners, Database)" at "10 credits per GB-hour" (raw, pricing page); the functions documentation page was downloaded but yielded no limits text.

Each is another third-party account, so the memo's point stands: any proxy is an account decision for Amelia.

#### 2d. JavaScript chart libraries and their sizes

Measured today from jsDelivr (script `/home/user/scree/_scratch/agents/b/sizes.sh`, output `/home/user/scree/_scratch/agents/b/sizes_output.tsv`): the browser build of each library's latest npm version (versions and licences read from `https://registry.npmjs.org/<package>/latest`), raw bytes and bytes after `gzip -9` locally.
A CDN's own compression (gzip or Brotli) will differ somewhat from `gzip -9`.

| Library | Version | Licence (npm) | File | Minified | gzip -9 |
|---|---|---|---|---|---|
| uPlot | 1.6.32 | MIT | `dist/uPlot.iife.min.js` | 51 KB | 22 KB |
| Frappe Charts | 2.3.0 | MIT | `dist/frappe-charts.umd.js` | 104 KB | 28 KB |
| Observable Plot | 0.6.19 | ISC | `dist/plot.umd.min.js` (also needs d3) | 212 KB | 69 KB |
| Chart.js | 4.6.3 | MIT | `dist/chart.umd.min.js` | 222 KB | 75 KB |
| d3 (whole bundle) | 7.9.2 | ISC | `dist/d3.min.js` | 281 KB | 92 KB |
| Highcharts | 13.1.1 | own licence | `highcharts.js` | 280 KB | 102 KB |
| Vega + Vega-Lite + Vega-Embed | 6.4.0, 6.5.0, 7.4.1 | BSD-3-Clause | `build/*.min.js` | 840 KB | 283 KB |
| ApexCharts | 8.10.0 | own licence | `dist/apexcharts.min.js` | 981 KB | 283 KB |
| ECharts (full) | 6.1.0 | Apache-2.0 | `dist/echarts.min.js` | 1,122 KB | 368 KB |
| plotly.js basic (scatter, bar, pie) | 4.3.1 | MIT | `plotly-basic.min.js` | 1,194 KB | 400 KB |
| plotly.js full | 4.3.1 | MIT | `plotly.min.js` | 4,821 KB | 1,481 KB |

(KB = 1,000 bytes; exact byte counts are in the TSV.)
Observable Plot plus d3 is about 162 KB gzipped together.

Licence notes (raw):

- Highcharts' file header says "A commercial license may be required depending on use"; its licence page says use is governed by the Standard License Agreement "unless Licensee is using the Software for a non-commercial purpose authorized by Highsoft which is governed by separate terms for non-commercial usage" (`https://www.highcharts.com/license`).
- ApexCharts' `LICENSE.md` (version 8.10.0 on jsDelivr) offers a free "Community License" for "individuals, non-profits, educators, and small businesses" under $2 million a year, and excludes "a hosted product where users build, customize, or configure charts", which needs its OEM licence.
  Whether a public cost comparer whose charts change with user inputs counts as that is a reading question I did not settle.

For scale: every library here is far smaller than the Shinylive first load (memo: roughly 35 to 50 MB with ggplot2).
The app's charts (a stacked cost bar, line charts of cost over years, sensitivity charts) are within what uPlot, Chart.js or Frappe can draw; uPlot is the smallest but is built for time series and has no bar chart type of its own (memory, not checked against its docs).

### 3. Lease features

Legal frame (raw): the Consumer Leasing Act and Regulation M apply to consumer leases with a total contractual obligation at or below a yearly threshold: "$73,400 or less in 2026" and "$76,300 or less in 2027" (Federal Reserve press releases, `https://www.federalreserve.gov/newsevents/pressreleases/bcreg20251215a.htm`, 2025-12-15; `https://federalreserve.gov/newsevents/pressreleases/bcreg20261125b.htm`, 2026-11-25).
A luxury lease above the threshold falls outside the protections quoted below (inference from the threshold wording).

#### 3a. Early termination

- Statute (15 U.S.C. 1667b(b), `https://www.law.cornell.edu/uscode/text/15/1667b`, raw): early termination charges "may be specified in the lease but only at an amount which is reasonable in the light of the anticipated or actual harm caused by the delinquency, default, or early termination".
- Regulation M, 12 CFR 1013.4(g) (eCFR renderer, `https://www.ecfr.gov/api/renderer/v1/content/enhanced/current/title-12?part=1013&section=1013.4`, raw) requires the lease to state "the amount or a description of the method for determining the amount", and, for a motor vehicle lease, the notice "You may have to pay a substantial charge if you end this lease early. The charge may be up to several thousand dollars. The actual charge will depend on when the lease is terminated. The earlier you end the lease, the greater this charge is likely to be."
- Federal Reserve consumer guide (`https://www.federalreserve.gov/pubs/Leasing/resource/different/early.htm`, undated, raw): the charge "is typically the difference between the remaining balance on the lease and the amount credited for the vehicle (realized value of the vehicle)"; the credit is "the actual wholesale price received for the vehicle or a wholesale value established by some other means"; it may add disposal fees, transfer fees and taxes, and "Some lessors also charge an additional amount, usually a fixed dollar amount"; it "may exceed the amount you would have paid if you had completed the lease".
- Toyota Financial Services (`https://www.toyotafinancial.com/us/en/end_of_lease_options/early_lease_return.html`, raw): for a return 31 days or more before maturity, "TFS will calculate your early return balance. Where applicable, TFS will use the lowest calculation of this balance based on your lease agreement", with the invoice "60-120 days after return" because the balance may depend on the auction sale.
  No formula or amount is published.
- **How it could be modelled:** charge at month k = (remaining lease balance at k) minus (wholesale value at k) plus a fixed early-termination fee plus the disposition fee, floored at 0.
  The remaining balance can be the adjusted cap cost amortised at the lease's implied rate (money factor times 2400) to month k, which ends at the residual at month n; the engine's `lease_payment()` in `R/lease.R` already has every input except the wholesale value, which the depreciation curve supplies.
  That formula is my reading of the Fed's description, not any lessor's contract; real leases use the actuarial or constant-yield method, whose results differ slightly (assumption, not checked against a contract).

#### 3b. Security deposits and multiple security deposits

- Regulation M 1013.4(b) (raw, same eCFR page) makes the lessor itemize "any refundable security deposit" in the amount due at signing.
  The engine already takes it: `lease_total_of_payments()` in `R/lease.R` subtracts `refundable_security_deposit` from the total of payments, as Regulation M's "total of payments" excludes it.
- TFS glossary (`https://www.toyotafinancial.com/us/en/glossary.html`, raw): a refundable security deposit is "generally refundable at lease end, provided there are no excess mileage, excessive wear or use charges"; the same glossary says "Closed-End Lease ... This is the only type of lease Toyota Financial Services utilizes."
- Multiple security deposits (MSDs), a BMW Financial Services example from a dealer's page (`https://www.bmwgrandblanc.com/msd`, a dealer, not BMW FS; raw): "The payment reduction grows with each MSD applied, up to a maximum of seven"; its 36-month, $70,000 MSRP example shows $1,232 a month with no deposit, $1,205 with 4 MSDs ($5,000 deposited) and $1,184 with 7 ($8,400).
  Its own totals are slightly off: it gives "$568" a year and "$1,704" over three years for 7 MSDs, while $1,232 minus $1,184 is $48 a month, $576 a year and $1,728 over 36 months (arithmetic).
- How much each deposit cuts the money factor is not published by BMW on any page opened; search summaries give 0.00007, 0.00004 and 0.00005 per deposit from a third-party site, the LeaseHackr wiki and a 2019 Edmunds thread (all unconfirmed, conflicting).
- **How it could be modelled:** a deposit is cash tied up for the term and returned at the end (less any end charges).
  Its cost is the opportunity cost of the deposit at the user's rate over the term; an MSD's benefit is the lower money factor the user types in.
  With the dealer's 7-MSD figures, $1,728 of payment savings on $8,400 held for three years is roughly a 6.9% simple yearly return (arithmetic, tax-inclusive payments); against a savings rate below that, MSDs win.
  The engine needs only: deposit amount (exists), number of MSDs as a note, money factor entered by hand (exists), and the opportunity-cost rate the app already uses for the rebate comparison.

#### 3c. Open-end leases

- Statute (15 U.S.C. 1667b(a), raw): where end-of-lease liability rests on the estimated residual value, it "shall be a reasonable approximation of the anticipated actual fair market value", with "a rebuttable presumption that the estimated residual value is unreasonable to the extent that the estimated residual value exceeds the actual residual value by more than three times the average payment allocable to a monthly period"; the presumption does not apply to damage "beyond reasonable wear and use, or to excessive use".
- Regulation M 1013.4(m) (raw) carries the same three-payment rule into the disclosure.
- Federal Reserve consumer guide (`https://www.federalreserve.gov/pubs/leasing/resource/consider/endopen_info1.htm`, undated, raw): "In an open-end lease, you are responsible for any difference if the actual value of the vehicle at scheduled termination is less than the residual value", and "in most open-end leases you are entitled to a refund if the actual value is greater".
- Availability: TFS uses closed-end leases only (glossary above, raw); the open-end products found in search are business TRAC leases (GM Financial, Ally ComTRAC, Ford commercial; search summary only, pages not opened).
  I found no current consumer open-end lease offer.
- **How it could be modelled:** end payment = max(residual minus realized value, minus a refund if the lease shares surplus), with the lessee's shortfall capped at three times the monthly payment unless excess wear or mileage applies, and realized value from the depreciation curve.
  Given no consumer offers found, my recommendation below is to leave it out.

#### 3d. Lease transfers (assumptions)

- GM Financial, lease assumption page (`https://www.gmfinancial.com/en-us/resources/lease-customers/lease-assumption.html`, raw): "A $625 transfer fee, along with any applicable taxes, are due to be paid by assuming lessee along with this paperwork."
- GM Financial's two lease assumption PDFs (`https://www.gmfinancial.com/content/dam/gmf/document-center/en-us/education/lease-assumption-program.pdf`, PDF modified 2020-02-27; `.../lease-assumption-process.pdf`, created 2021-04-09; raw) say "$595", "Original and assuming lessees must reside in the same state", and "Lease is not in the first six months or the last 12 months of the contract end date".
  A Cadillac Financial fact sheet (`https://cadillacfinancial.com/content/dam/gmf/en-us/document-center/education/Lease-Assumption-Fact-Sheet_gmf.pdf`, created 2023-05-11; raw) says "$625" and "Minimum six months remaining in lease term".
  So the fee rose from $595 to $625 between 2021 and 2023 (inference from PDF dates), and the newer sheet's eligibility wording differs from the older PDFs.
- TFS (early lease return page, raw): someone taking over the lease should "contact us at 800-874-8822 to learn more about transfer criteria and options"; no fee printed.
  A Swapalease listing says TFS charges a $200 transfer fee, restricted in the first 60 days and last six months, with the original lessee released (search summary of `https://swapalease.com/help/lease-company/toyota-financial-services`; unconfirmed).
- Whether the original lessee stays liable after a GM Financial assumption was not found on GM Financial's pages (a search summary of third-party sites says released; unconfirmed).
- **How it could be modelled:** as an exit at month k: the leaver pays the transfer fee (if the seller pays it), any marketplace listing fee and any incentive offered to the taker, and stops paying; the comparison is against early termination (3a) at the same month.
  The figures are per-lessor and change, so a hand-entered fee with GM Financial's $625 as an example in help text fits better than a default.

#### 3e. Excess wear and use

- Regulation M 1013.4(h)(2) and (3) (raw): the lease must state the lessor's wear and use standard, "which must be reasonable", with the notice "Excessive Wear and Use. You may be charged for excessive wear based on our standards for normal use."
- GM Financial wear and use guide (`https://www.gmfinancial.com/en-us/resources/lease-end/wear-and-use.html`, raw): fine is "Fewer than 4 dings per panel less than 2 inches", "1 dent equal to or less than 4 inches or 1 scratch less than 6 inches per panel", "Cracked glass less than ½ inch diameter", "Undamaged tires with a minimum 4/32-inch tread", wheel scratches up to 3 inches; anything beyond needs repair.
  No dollar charges are published.
- TFS glossary (raw): excess wear includes "missing parts, scratches, dents, mismatched/bald tires, cracked glass, ripped/torn/burned interior, and inoperable mechanical parts"; the lessee must "repair the excessive wear and use or pay the lessor the estimated cost to repair".
- TFS Excess Wear and Use Protection brochure (`https://www.toyotafinancial.com/content/dam/tmcc-webcommons/toyotafinancial/documents/vehicle_protection_plans/excess_wear_and_use_protection/TFS_EWU_Digital_Brochure_(7-21-PRESENT).pdf`, raw): waives "Each covered single event valued at $1,000 or less", "Each covered missing part or equipment valued at $200 or less", "Up to a maximum of $5,000 in total excess wear and use charges", and "is not available in all states".
  Its price is not in the brochure.
  Toyota's 2012 launch release said "The TFS/LFS Excess Wear & Use Protection Plan is currently not available in AK, NE, NY, TX and UT" (`https://pressroom.toyota.com/tfs-unveils-new-excess-wear-use-protection-plan/`, 2012-03-22, raw); whether Nebraska is still excluded is not known.
- **How it could be modelled:** an expected end-of-lease wear charge entered by hand (default $0), plus the tire point: a lease near 4/32-inch tread at turn-in may need a tire set, which the maintenance module's tire cost could supply.
  A wear-protection product is a price the user types in against the cap it waives; no national average charge was found, so no default is defensible.

## Recommendation (the agent's, for Amelia to confirm)

1. **CPO:** the discount is likely real at one credit union but is not confirmed from its own page, so I recommend offering it as an optional "CPO rate discount (percentage points)" field with default 0, and help text saying some lenders discount CPO cars (one credit union reportedly 0.25% for a same-brand dealer purchase, unconfirmed) while most of the eight lender pages opened have no CPO category.
   This matches her answer's "offer as an option" without asserting a default from an unconfirmed source; it is also equivalent to typing a lower APR, so it is cheap and easy to remove.
   CPO stays "used" for rates by default (unchanged from `research/2026-12-05-b-money-tax.md`, F8).
   If Amelia opens Columbia's rate sheet and sees the line, the help text can drop "unconfirmed"; the default should still stay 0, since it is one lender.
2. **Hosting:** nothing found changes the memo's provisional choice (Shinylive on GitHub Pages, decided only after the load test).
   Self-hosted Shiny Server is the cheapest server option (about $6 a month, or $0 on Oracle with a 1 GB x86 machine, untested) but adds patching, a TLS proxy and an account; I would rank it below Posit Connect Cloud unless Amelia wants to run a server anyway.
   Netlify's free credits are too small for a Shinylive app; Cloudflare Pages fits (25 MiB file cap) if a second static host is ever needed.
   For a plain JavaScript page, Chart.js (75 KB gzipped, MIT) is the plain default; uPlot (22 KB) if only line charts are needed; avoid Highcharts and ApexCharts for licence reasons and plotly.js for size.
3. **Lease features**, in order of value:
   (a) security deposits: already modelled; add the opportunity cost of the deposit and help text on MSDs (money factor by hand);
   (b) excess wear: one hand-entered expected charge, default $0, with GM Financial's thresholds as help text;
   (c) early termination: an optional "end the lease at month k" scenario using the Fed's description, labelled as an estimate, since lessors do not publish their formulas;
   (d) lease transfer: hand-entered fee in the same "exit at month k" scenario, GM Financial's $625 in help text;
   (e) open-end leases: leave out, as no consumer offer was found; add later if one appears.
   (c) and (d) need a lease balance by month, which the engine does not compute yet; that is the one new function they need.

## Unverified

- Columbia Credit Union's CPO discount and its condition (same-brand dealership); check: Amelia opens `https://www.columbiacu.org/auto-loans/` or the 2026-05-15 rate sheet in a browser and looks for the CPO line.
- That no other bank or credit union has a CPO category; eight pages opened is not a survey.
  Check: open five more lender rate pages and search for "certified".
- That the open-source Shiny Server lacks built-in HTTPS (read from the "PRO" markers on the guide's contents, not from a statement); check: read the guide's SSL section.
- That Shiny Server plus R runs acceptably in 1 GB of memory; check: install on a 1 GB machine and load the app.
- That Oracle reclaims idle Always Free instances as described; the passage was seen only in a short extract; check: read the full "Idle Always Free compute instances" paragraph.
- Vercel Hobby's non-commercial limit (recalled, not read); check: Vercel's terms page.
- Cloudflare Pages bandwidth on the free plan (not read); check: the Pages pricing page.
- That uPlot has no bar chart type; check: its README or demos.
- How Shiny's own htmlwidgets packages (echarts4r, highcharter) would change the Shinylive size; not researched.
- The per-deposit money factor reduction for BMW MSDs (three conflicting search figures); check: BMW Financial Services' own program page or a dealer quote.
- The early termination formula as a lessor computes it (actuarial versus my amortisation); check: a real lease contract's early termination clause.
- Whether GM Financial releases the original lessee after assumption, and whether TFS's transfer fee is $200; check: GM Financial and TFS customer service, or a current TFS document.
- Whether TFS's Excess Wear and Use Protection is now sold in Nebraska; check: a Lincoln Toyota dealer or TFS.
- Whether Nebraska taxes a lease transfer fee or an early termination charge; not researched (belongs with the Nebraska engine).

## Sources Amelia might fetch

- Columbia Credit Union, auto loans page and rate sheet dated 2026-05-15 (both answered HTTP 429 today): `https://www.columbiacu.org/auto-loans/`, `https://www.columbiacu.org/wp-content/uploads/Vehicle_Loans_05.15.2026.pdf`. Settles the CPO discount.
- Cars.com, "Can a CPO car help you get a better auto loan rate" (HTTP 403): `https://www.cars.com/articles/can-a-cpo-car-help-you-get-a-better-auto-loan-rate-465332/`. Context on CPO rates, low priority.
- BMW Financial Services' own MSD terms (no official page found); a BMW dealer quote would also do.

## Sources

All read 2026-12-09.

CPO:
- Columbia Credit Union (429; search summaries only): `https://www.columbiacu.org/wp-content/uploads/Vehicle-Loans_09.15.2025.pdf`, `https://www.columbiacu.org/auto-loans/`, `https://www.columbiacu.org/wp-content/uploads/Vehicle_Loans_05.15.2026.pdf`
- [Truliant FCU interest rates](https://www.truliantfcu.org/rates/used-auto-loans), effective 2026-12-08
- [RiverMark CU auto loan rates](https://www.rivermarkcu.org/rates/loans/auto), dated 2026-12-08

Hosting:
- [Shiny Server admin guide](https://docs.posit.co/shiny-server/), version 1.5.24
- [Oracle Cloud Always Free resources](https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm)
- [DigitalOcean droplet pricing](https://www.digitalocean.com/pricing/droplets)
- [Hetzner Cloud](https://www.hetzner.com/cloud/)
- [ShinyProxy](https://www.shinyproxy.io/)
- [Hugging Face Spaces overview](https://huggingface.co/docs/hub/spaces-overview)
- [Cloudflare Pages limits](https://developers.cloudflare.com/pages/platform/limits/), updated 2026-11-28
- [Netlify pricing](https://www.netlify.com/pricing/)
- [Vercel Hobby plan](https://vercel.com/docs/plans/hobby), [Vercel fair use guidelines](https://vercel.com/docs/limits/fair-use-guidelines)
- [GitLab.com settings (Pages)](https://docs.gitlab.com/user/gitlab_com/)
- [Codeberg Pages](https://docs.codeberg.org/codeberg-pages/)
- [Deno Deploy pricing](https://deno.com/deploy/pricing)
- npm registry (`https://registry.npmjs.org/<package>/latest`) and jsDelivr (`https://cdn.jsdelivr.net/npm/<package>@<version>/<file>`) for the chart libraries in 2d
- [Highcharts licence](https://www.highcharts.com/license); ApexCharts `LICENSE.md` at `https://cdn.jsdelivr.net/npm/apexcharts@8.10.0/LICENSE.md`

Leasing:
- [15 U.S.C. 1667b (Cornell LII)](https://www.law.cornell.edu/uscode/text/15/1667b)
- [12 CFR 1013.4 (eCFR)](https://www.ecfr.gov/api/renderer/v1/content/enhanced/current/title-12?part=1013&section=1013.4)
- [Federal Reserve, 2026 thresholds](https://www.federalreserve.gov/newsevents/pressreleases/bcreg20251215a.htm), 2025-12-15; [2027 thresholds](https://federalreserve.gov/newsevents/pressreleases/bcreg20261125b.htm), 2026-11-25
- [Federal Reserve, Leasing vs. Buying: Early Termination](https://www.federalreserve.gov/pubs/Leasing/resource/different/early.htm)
- [Federal Reserve, open-end lease end](https://www.federalreserve.gov/pubs/leasing/resource/consider/endopen_info1.htm)
- [TFS early lease return](https://www.toyotafinancial.com/us/en/end_of_lease_options/early_lease_return.html); [TFS glossary](https://www.toyotafinancial.com/us/en/glossary.html); [TFS Excess Wear and Use Protection brochure](https://www.toyotafinancial.com/content/dam/tmcc-webcommons/toyotafinancial/documents/vehicle_protection_plans/excess_wear_and_use_protection/TFS_EWU_Digital_Brochure_(7-21-PRESENT).pdf); [Toyota pressroom, 2012 launch](https://pressroom.toyota.com/tfs-unveils-new-excess-wear-use-protection-plan/)
- [GM Financial lease assumption](https://www.gmfinancial.com/en-us/resources/lease-customers/lease-assumption.html); [assumption program PDF](https://www.gmfinancial.com/content/dam/gmf/document-center/en-us/education/lease-assumption-program.pdf); [assumption process PDF](https://www.gmfinancial.com/content/dam/gmf/document-center/en-us/education/lease-assumption-process.pdf); [Cadillac Financial fact sheet](https://cadillacfinancial.com/content/dam/gmf/en-us/document-center/education/Lease-Assumption-Fact-Sheet_gmf.pdf)
- [GM Financial wear and use](https://www.gmfinancial.com/en-us/resources/lease-end/wear-and-use.html)
- [BMW of Grand Blanc, MSDs](https://www.bmwgrandblanc.com/msd) (dealer page)

## Confirmed later on 2026-12-09 (from a page Amelia saved)

- CPO discount confirmed from the lender's own page: Columbia Credit Union's auto loans page, saved by Amelia on 2026-12-08 (SingleFile), says "Certified Pre-Owned (CPO) vehicles purchased at a dealership of the same brand are eligible for a 0.25% APR discount on your auto loan down to our floor of 5.24% APR." Its disclosures say the APRs are "accurate as of November 19, 2026" and range from 5.24% to 14.99%.
  The same page offers 0.25% off for a hybrid and 0.50% for a fully electric car (its Alternative Fuel Program), and 0.25% for automatic payments from its checking account, each down to the same floor.
  One lender in Washington and Oregon, so it supports an optional field, not a default.
