# Platform comparison memo (part F)

Follow-up work for `cairns/car-shopping/README.md`, task contract v1.0 (2026-12-02), part F.
Written 2026-12-02 by a Claude Code agent (Claude Opus 5.5).
Every source below was accessed on 2026-12-02 unless it says otherwise.
Pages were downloaded with curl and read as text converted from the raw HTML; WebSearch results are labelled "snippet only, not opened" where they were not opened.
Downloads are in `_scratch/followups/platform-memo-downloads/`; the scripts that converted pages and measured package sizes are in `_scratch/followups/platform-memo-scripts/`.
The downloads and scripts named here stayed in the session's scratch folder and were not committed, so they are not in this repository.
The decision is Amelia's; this memo only lays out what bears on it.

## Summary

The three options are (1) a plain JavaScript static page, (2) R with Shiny compiled to run in the browser through Shinylive and webR, both hosted free on GitHub Pages, and (3) a regular Shiny app on a server.
The data feeds split the same way for options 1 and 2: both run entirely in the browser, so both can call EPA fuel economy and NHTSA vPIC live (keyless, CORS open) and neither can hold a secret key.
Of the feeds the research found, only MarketCheck truly needs a server at request time: its terms (last updated 2026-10-20) require the key to stay confidential and forbid any cache, CDN cache or derivative database of its data beyond a single end-user request.
FRED also forbids caching and sends no CORS header, but the Fed rate it would supply changes quarterly in practice, so a dated value hand-refreshed from the G.19 release page loses little.
EIA sends a CORS header and its terms (as read on 2026-12-01) have no key-secrecy or caching clause, so a scheduled GitHub Actions build holding the key as a repository secret can refresh a dated price file for a static page without exposing the key.
Every R package the engine plausibly needs (stats, which ships with R; `jsonlite`, `xml2`, `minpack.lm`, `shiny`, `bslib`, `ggplot2`, `plotly`, `testthat`) is listed in the webR binary repository, but a listing shows a binary was built, not that it works under webR; that was not tested.
The cost of option 2 is first-load size: the shiny and bslib dependency closure alone is 21.2 MB of compressed webR binaries, 35.0 MB with ggplot2 and 68.7 MB with plotly, before webR itself (its main `R.wasm` file is 12.4 MB); these are measured file sizes, not load times.
Option 3 holds keys natively but needs a hosting account: shinyapps.io's free plan is 5 applications and 25 active hours with no secret variables per its comparison table, and Posit now recommends Connect Cloud, whose free plan is for public GitHub repositories and supports secret variables.
Recommendation: a static page (option 1 or 2) with a dated settings table for slow-moving values and, if EIA weekly prices are wanted live, a scheduled build with the key as a secret; between the two, option 2 (Shinylive) if Amelia wants to write and maintain the engine in R, option 1 if fast loading on the website matters more.
MarketCheck automation (plan option 1 for depreciation) is the one thing that would force either a small proxy (for example a Cloudflare Worker, free up to 100,000 requests a day) or option 3; since its free-tier coverage is still unconfirmed, it should not drive the platform choice now.

## Results

### 1. What the app needs, from the research notes

The needs below are read from the cairn README and the five research notes of 2026-12-01; nothing here re-checks those notes except where it says so.

| Feed or input | Key | Browser access (CORS) | Caching terms | How often it changes | Source note |
|---|---|---|---|---|---|
| EPA fuel economy web service (MPG, kWh per 100 miles, PHEV utility factor) | None | `access-control-allow-origin: *` | No terms found on the API page | Per model year | running costs, finding 1 |
| NHTSA vPIC (VIN decode) | None | `access-control-allow-origin: *` | No terms found | Rarely | running costs, finding 6 |
| EIA API v2 (Midwest PADD 2 weekly gasoline, Nebraska residential electricity) | Free key, must go in the URL | `access-control-allow-origin: *` on the petroleum route | No secrecy or caching clause in the terms read | Weekly (gas), monthly (electricity) | running costs, findings 2 to 4 |
| FRED (G.19 new-car rates) | Free key, needs a FRED account | No CORS header observed | Forbids "storing, caching, or archiving"; notice required | Quarterly in practice (February, May, August, November samples) | running costs, finding 5 |
| Federal Reserve G.19 release page | None | Not a feed; read by hand | Not checked | Monthly release, quarterly values | running costs, finding 5; financing |
| Experian credit-tier table | None | Not a feed; a blog table | Not checked | Quarterly, one to two quarters behind | financing, finding 4 |
| Nebraska Department of Revenue rate file (city sales tax rates) | None | Not checked | Not checked | Quarterly zip of CSV files | Nebraska, findings 1 and data feeds |
| Nebraska motor vehicle tax and fee tables | None | Statute text | Not applicable | When the law changes | Nebraska |
| MarketCheck (listing statistics, price prediction) | Key, must stay confidential | Not checked (moot: the key cannot be in a browser) | No cache beyond a single end-user request (see finding 2 below) | Live | depreciation, MarketCheck section; README |

The engine itself (README, "The cost model" and "Proposed build phases") is arithmetic plus one curve fit: loan amortization, lease payment, money factor conversion, Nebraska tax and fee lookups, fuel cost, and fitting `value_t = price * (1 - d1) * (1 - d)^(t - 1)` with a mileage adjustment to a few price points.
Inference, not checked against any source: taking logs turns that curve into `log(value) = log(price) + log(1 - d1) + (t - 1) * log(1 - d)`, which is linear in its unknowns, so if the mileage adjustment is also multiplicative the fit is an ordinary least-squares regression on log prices, a few lines in any language.
That weakens one argument for R (that it has the fitting tools) without removing it, since `nls()` or `minpack.lm` would also fit non-linear variants such as the third "break age" parameter the depreciation note raises.

### 2. MarketCheck terms, re-read

The depreciation note (line 172) says MarketCheck's terms page was not reopened; I read it in raw text on 2026-12-02 ([MarketCheck terms](https://developers.marketcheck.com/terms), "Last updated Oct 20, 2026").

- Section 1.3: "You must keep your API keys, dashboard login credentials, and any MCP authentication material secure and confidential."
- Section 5.1.4 forbids to "Cache, store, archive, persist, copy, or otherwise retain MarketCheck API responses or MarketCheck Data beyond the minimum operational period required to display the data within a single end-user request or user-session", and adds: "You will not build an offline copy, mirror, derivative database, snapshot, training corpus, or historical archive of MarketCheck Data."
- Section 7.1: "caching of API responses beyond what is strictly necessary to render a single end-user request is prohibited . You will not maintain a persistent cache, a TTL-extended cache, a CDN cache, a database mirror, or any equivalent for MarketCheck Data."
- Section 7.2 allows "transient in-memory caching for the duration of a single end-user request (typically seconds)", not shared across users.
- Section 3.2: "You may display MarketCheck Data within your own applications to your own end users".
- Section 8.1: on request, display "Data powered by MarketCheck".

What this means for each platform:

- Options 1 and 2 cannot call MarketCheck from the page, because the key would be in the browser; they need a separate server-side proxy that holds the key and passes each response straight through.
- Option 3 can call it from the Shiny server, but must not keep responses across sessions, so Shiny's own caching (`bindCache()` and similar) must not be used on MarketCheck results.
- Interpretation, Amelia's call: whether storing the fitted `d1` and `d` for a model (numbers computed from MarketCheck medians) counts as a "derivative database" under 5.1.4. Read strictly, the fit has to be recomputed from live calls for each user session, which costs about 8 of the 500 free monthly calls per car (README, plan option 1).
- Any public proxy or public Shiny app spends Amelia's quota on whoever visits; the free plan's calls "stop at the cap until the next month" (depreciation note, MarketCheck section).

### 3. R package availability under webR and Shinylive

- webR installs only pre-compiled WebAssembly binaries: "It is not possible to install packages from source in webR" ([r-shinylive site](https://posit-dev.github.io/r-shinylive/), shinylive 0.5.0, quoting webR); the public repository is `https://repo.r-wasm.org/` ([webR docs, Installing R Packages](https://docs.r-wasm.org/webr/latest/packages.html), webR 0.6.2-dev documentation).
- I downloaded the repository index for R 4.5 ([PACKAGES, 4.5](https://repo.r-wasm.org/bin/emscripten/contrib/4.5/PACKAGES), 23,559 packages), and for comparison 4.4 (21,623) and 4.6 (24,640).
  Which R version the current Shinylive assets use was not checked (see Blocked).
- Listed versions in the 4.5 index:

  | Package | Use in this app | 4.5 index | 4.6 index |
  |---|---|---|---|
  | stats (base R) | `nls()`, `optim()`, `lm()` for the curve fit | Ships with R, not in the index | Ships with R |
  | jsonlite | Parse vPIC JSON | 2.0.0 | 2.0.0 |
  | xml2 | Parse EPA XML (see below) | 1.5.2 | not looked up |
  | minpack.lm | Non-linear fit, if `nls()` is not enough | 1.2-4 | 1.2-4 |
  | shiny | Interface | 1.11.1.8000 | 1.13.0.8000 |
  | bslib | Layout | 0.10.0 | 0.12.0 |
  | ggplot2 | Stacked cost bar, sensitivity charts | 4.0.3 | 4.0.3 |
  | plotly | Interactive charts (optional) | 4.12.0 | not looked up |
  | DT, reactable, gt | Tables (optional) | 0.34.0, 0.4.5, 0.11.1 | not looked up |
  | testthat | Tests | 3.3.2 | 3.3.2 |
  | httr2, curl | Not usable for plain fetches in webR (see below) | 1.2.2, 7.1.0 | not looked up |

- **Availability could not be checked beyond the listing**: a listing shows a binary was built for webR, not that every function works there.
  The check that would settle it: export a minimal Shinylive app that loads each package and calls the functions the engine uses, and open it in a browser.
- A quirk found while measuring: the index's `webr` entry is an unrelated CRAN package ("webr" by a different author, importing moonBook, flextable and others), while webR's own `httpuv` build imports `webr`, meaning webR's preinstalled support package of the same name.
  A naive dependency count that follows the index entry inflates the shiny closure from 30 to 166 packages; my script excludes it.
- **Networking in webR** ([webR docs, Networking](https://docs.r-wasm.org/webr/latest/networking.html)): "WebAssembly ... doesn't support direct network socket connections"; base R's `download.file()` is patched to fetch through the browser, but "The server hosting the file must supply CORS ... headers" and "Only simple HTTP/HTTPS GET requests are supported. You cannot use another HTTP method, set headers, or use any of the advanced options available in curl/httr2."
  `curl` and `httr2` need a WebSocket-to-TCP proxy server, which defeats the point of a static page.
- **Consequence for the EPA feed under option 2:** the running-costs note fetched JSON by sending an `Accept: application/json` header.
  One call I made on 2026-12-02 without that header ([`/ws/rest/vehicle/menu/year`](https://www.fueleconomy.gov/ws/rest/vehicle/menu/year)) returned `content-type: application/xml` with `access-control-allow-origin: *`.
  So from webR, which cannot set headers, the EPA service answers in XML, to be parsed with `xml2`; not tested in webR.
  vPIC takes `format=json` in the URL, so it is unaffected.

### 4. Hosting and cost

**GitHub Pages (options 1 and 2)** ([GitHub Pages limits](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits)):

- "GitHub Pages is available in public repositories with GitHub Free", and in private repositories only on paid plans.
- "Published GitHub Pages sites may be no larger than 1 GB", "a soft bandwidth limit of 100 GB per month", and deployments time out after 10 minutes.
- Cost: $0 on a public repository.
- Whether the repository that would publish the app (Scree, or the website's repository) is public was not checked.

**First-load size of a Shinylive app (option 2)**, measured on 2026-12-02 from `content-length` headers of the webR repository's R 4.5 binaries (script `platform-memo-scripts/sizes.sh`, output `platform-memo-downloads/sizes_4.5.txt`):

| Packages asked for | Packages in the dependency closure | Compressed binaries |
|---|---|---|
| shiny, bslib | 30 | 21.24 MB |
| shiny, bslib, ggplot2 | 40 | 34.97 MB |
| shiny, bslib, ggplot2, plotly | 68 | 68.68 MB (stringi alone is 14.08 MB) |

- webR's CDN serves `R.wasm` at 12,391,177 bytes, `R.js` at 785,875, and also `R.bin.wasm` (5,900,311) and `R.bin.data` (5,333,508) ([webR CDN](https://webr.r-wasm.org/latest/R.wasm), HEAD requests); which of these a Shinylive export loads was not checked.
- So a first visit downloads very roughly 35 to 50 MB with ggplot2 and no plotly; this is an inference from file sizes, not a measured page load.
- Shinylive now bundles package binaries into the exported site at export time, for reproducibility ([tidyverse blog, Shinylive 0.8.0](https://www.tidyverse.org/blog/2024/10/shinylive-0-8-0/), October 2024), and that post reports one complex app's load time falling "from over a minute to just 15 seconds" with webR's newer package format.
- Posit's Shinylive page (written for Python) lists the general limits: "Large download size", "No secrets: Code and data for the application must be sent to the browser, so it can't be kept secret from the user", and "Restricted network", with the browser cache making later visits fast ([Shinylive: Shiny + WebAssembly](https://shiny.posit.co/py/get-started/shinylive.html), undated).
- At 50 MB per first visit, 100 GB a month is about 2,000 first visits (arithmetic, assuming no browser caching), well above personal use.

**A plain JavaScript page (option 1)** has no runtime to download; the app is its own code plus any chart library.
Its size was not estimated, since no library has been chosen.

**Regular Shiny hosting (option 3):**

- shinyapps.io ([shinyapps.io](https://www.shinyapps.io/)): Free $0 with "5 Applications" and "25 Active Hours"; Starter $13 a month (25 applications, 100 active hours); Basic $49; Standard $119; Professional $349.
  The page's own comparison table lists "Secret variables" as "Yes" for Connect Cloud and "No" for shinyapps.io, and says "Connect Cloud is our recommended platform for new projects."
  The raw text does not say whether active hours are per month.
- Posit Connect Cloud ([Connect Cloud plans documentation](https://docs.posit.co/connect-cloud/user/account/plans.html)): the Free plan is "For individuals who want to share applications and documents publicly from code in public GitHub repositories" and shows a "Powered by Connect Cloud" badge; numbers are on a plans page that rendered no text without JavaScript (see Blocked).
  The Beta announcement of December 2024 gave Free 4 GB RAM, 2 CPUs, 20 active hours, up to five applications, with active-hour limits not enforced during Beta ([Connect Cloud Beta post](https://docs.posit.co/connect-cloud/whats-new/posts/2024-12-01-connect-cloud-beta.html), December 2024); these may be out of date.
  A Posit announcement puts Basic at $19 a month (snippet only, not opened).
- Connect Cloud stores an API key as a secret variable: "Connect Cloud stores it encrypted and passes it to your app when the app runs. The app reads it by name from the ... environment variable" ([Connect Cloud, Shiny for R with secrets](https://docs.posit.co/connect-cloud/how-to/r/llm-shiny-r.html)).
- Both need a Posit account, which is a third-party sign-up (Amelia's call).
- Self-hosting Shiny Server was not researched.

**A proxy for static pages (variant of options 1 and 2)** ([Cloudflare Workers pricing](https://developers.cloudflare.com/workers/platform/pricing/)): the Workers Free plan gives "100,000 per day" requests and "10 milliseconds of CPU time per invocation", enough for a pass-through proxy; it needs a Cloudflare account.
Other proxy hosts were not compared.

**Scheduled refresh without a server (any option)**: GitHub Actions is "free for standard GitHub-hosted runners in public repositories" ([Actions billing](https://docs.github.com/en/actions/concepts/billing-and-usage)); secrets are encrypted and "automatically redact[ed]" from logs, though "this redaction is not guaranteed" ([Actions secrets](https://docs.github.com/en/actions/concepts/security/secrets)).
Scheduled workflows "will only run on the default branch", can be delayed at busy times, and "In a public repository, scheduled workflows are automatically disabled when no repository activity has occurred in 60 days" ([events that trigger workflows](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows)).
That last point matters for a hobby app: a weekly EIA refresh silently stops after two quiet months unless something commits or it is re-enabled, so the page should show the data's date.
This route suits EIA (no caching clause found) and the Nebraska rate file; it does not suit FRED (caching forbidden) or MarketCheck (no stored copy at all).

### 5. How tests would run

- **Option 1 (JavaScript):** Node's built-in test runner, `node:test`, "is now stable" since Node v20.0.0 ([Node.js test runner docs](https://nodejs.org/api/test.html), v26.14.0 documentation), so the engine's tests need no package installs; they run locally and in GitHub Actions.
  The part E fixtures (language-neutral JSON) load directly.
- **Option 2 (Shinylive):** the engine is ordinary R functions, so `testthat` runs them in native R, locally in Positron and in GitHub Actions, without the browser.
  The same code then runs under webR in the browser; whether webR's arithmetic matches native R to the fixtures' tolerances is expected (both are IEEE double precision) but not tested.
  A check that the exported app loads and computes in a browser needs a headless browser run; not researched in detail.
- **Option 3 (regular Shiny):** `testthat` for the engine as in option 2, and `shinytest2` for the interface if wanted; `shinytest2` 0.5.1 is even listed in the webR index, but it drives a real browser and is meant for native R.
- In every option the engine can be kept free of interface code, which is what the README's v0 phase already asks.

### 6. Effort

These are my judgements, not sourced figures.

| | Option 1: plain JavaScript | Option 2: R via Shinylive | Option 3: regular Shiny |
|---|---|---|---|
| Engine | Write in JavaScript; curve fit by hand (small, per finding 1) | Write in R; `nls()` available | Same R code as option 2 |
| Interface | Hand-built form and charts, or a chart library from a CDN | Shiny and bslib, ggplot2 | Same as option 2 |
| Language Amelia reviews most easily | Less likely (her tools are R and Positron, per her global instructions) | Yes | Yes |
| Feeds: EPA, vPIC | `fetch()` with JSON | `download.file()`; EPA comes as XML | Any R HTTP client |
| Feeds: EIA, FRED, G.19, Experian, Nebraska | Dated settings table; EIA by scheduled build if wanted | Same as option 1 | Can call EIA and FRED live from the server (FRED notice required) |
| MarketCheck | Needs a proxy | Needs a proxy | Direct, no caching |
| Hosting work | Copy files to Pages | `shinylive::export()` then Pages; a ready GitHub Actions workflow exists | Account, deploy, keep under free-tier hours |
| Accounts needed | None (EIA key only for live gas prices) | Same as option 1 | Posit account, plus any API keys |
| First load | Small | Tens of MB, seconds (section 4) | Server start-up when the app has idled; not measured |
| Moves later | Engine rewrite to move to R | Same code moves to option 3 if a server is ever needed | Same code moves to option 2 if keys are dropped |

The last row is the strongest structural point: options 2 and 3 share the engine and the interface, so choosing option 2 now keeps option 3 open at little cost, while option 1 does not.

### 7. Each option's cost and blocker

| Option | Money | Main blocker or cost |
|---|---|---|
| 1. Plain JavaScript static page on GitHub Pages | $0 | No secret keys in the page, so MarketCheck needs a separate proxy and FRED a hand-refreshed value; engine and charts written in a language Amelia does not normally work in. |
| 2. R via Shinylive on GitHub Pages | $0 | Same key limits as option 1; first load of tens of MB; webR package behaviour untested beyond listings; EPA feed returns XML. |
| 3. Regular Shiny app | $0 on a free tier, $13 to $19 a month and up beyond it | Needs a Posit (or other) hosting account; free tiers cap active hours and app count; shinyapps.io lists no secret variables, Connect Cloud's free plan requires a public GitHub repository; does not sit as a static page in the website's "fun" section. |

### 8. Recommendation

A static page, hosted on GitHub Pages, with a dated settings table for the slow-moving values (Fed rate from G.19, Experian tier table, Nebraska rates and fees) and, optionally, a scheduled GitHub Actions build that refreshes EIA prices with the key held as a repository secret.
Between the two static options, **R via Shinylive (option 2)**, because the engine and its tests are then R that Amelia can read and run in Positron, and the same code moves to a regular Shiny server later if MarketCheck automation ever requires one.

It rests on these findings:

- EPA and vPIC are keyless and CORS-open (running costs, findings 1 and 6), so the live lookups planned for v2 work from a static page.
- The Fed rate is quarterly in practice and FRED forbids caching (running costs, finding 5), so a dated hand-refreshed value costs little accuracy and avoids FRED's terms entirely.
- EIA's terms as read have no secrecy or caching clause (running costs, finding 4), which allows a scheduled build that keeps the key out of the page.
- MarketCheck is the only feed that needs a server at request time (section 2), and whether its free tier covers the needed endpoints is still unconfirmed (depreciation note; README open thread).
- The packages the engine and interface need are listed for webR (section 3); untested.

What would change it:

- **If first-load size matters** (for example, the page is meant to open quickly on a phone from the website), option 1 wins; measuring a minimal exported Shinylive app in a browser would settle how slow it really is.
- **If Amelia would rather the engine be JavaScript** (for example, to learn it, or to keep the website free of webR), option 1; the part E fixtures make the engine portable either way.
- **If MarketCheck's free tier turns out to cover listing search and she wants plan option 1 automated**, either keep option 2 and add a small proxy (Cloudflare Worker or similar; another account) or move to option 3, which the shared R code makes cheap.
- **If she wants the Fed rate or EIA prices fetched live at each use without a build step**, option 3 (server-side calls with the FRED notice).
- **If a webR test shows a needed package failing**, option 3, or option 1 if the failing piece is in the interface.
- **If she does not want any third-party account**, option 1 or 2 with every key-bound value in the dated settings table.

## Corrections to existing notes

None of the existing notes is wrong on what this memo checked.
Additions the integrating session may want to make (not edits I made):

- `research/2026-12-01-depreciation.md`, line 172, "https://developers.marketcheck.com/terms: not reopened (the README records it as read 2026-12-01)": the terms were re-read in raw text on 2026-12-02 (page "Last updated Oct 20, 2026"); they confirm the key-secrecy and no-caching points and add that a "CDN cache" and any "derivative database" are also prohibited (sections 5.1.4 and 7.1; finding 2 above).
- `research/2026-12-01-running-costs-data.md`, finding 1 (lines 27 and 146): the EPA web service returns XML unless the request sends `Accept: application/json` (one call, 2026-12-02); that matters for webR, which cannot set request headers.
- README, open thread "Platform": the EIA key need not mean a proxy; a scheduled build holding the key as a GitHub Actions secret also keeps it out of the page, subject to scheduled workflows being disabled after 60 days without repository activity (finding 4 above).

## Still unverified

Each with the check that would settle it.

- That the listed webR packages (`shiny`, `bslib`, `ggplot2`, `xml2`, `jsonlite`, `minpack.lm`) work under webR for this app: only their listing was checked. Check: export a minimal Shinylive app using each, and open it in a browser.
- The first-load time of a Shinylive app with shiny, bslib and ggplot2: only file sizes were measured, and which webR core files Shinylive loads was not checked. Check: export a hello-world app and time a cold load in a browser's network panel.
- Which R version (4.4, 4.5 or 4.6 repository) the current Shinylive assets use: all three indexes exist and their package versions differ. Check: run `shinylive::assets_info()` after installing shinylive 0.5.0, or read the Shinylive release notes.
- That `download.file()` inside a Shinylive app can read the EPA XML and vPIC JSON: only webR's general networking docs were read. Check: one call of each from a test Shinylive app.
- That webR and native R give the same numbers on the part E fixtures within their tolerances: expected from shared double-precision arithmetic, not tested. Check: run the fixture tests in both.
- Connect Cloud's current Free plan limits: the plans page rendered no text without JavaScript; the figures above are from December 2024. Check: open https://connect.posit.cloud/plans in a browser.
- shinyapps.io's active-hour period (per month or otherwise): not in the raw page text. Check: the shinyapps.io user guide's billing section.
- Whether a pass-through proxy satisfies MarketCheck's terms for a public page (section 3.2 allows display "to your own end users"; 5.1.1 forbids making the Service or credentials available to third parties): reading of the terms only. Check: MarketCheck support, or Amelia's own reading.
- Whether the Federal Reserve's own site terms allow a scheduled build to store G.19 values (as opposed to FRED's, which forbid it): not looked at. Check: the federalreserve.gov website policies page.
- Whether the Nebraska Department of Revenue rate zip sends a CORS header: not checked, and only matters if the page fetches it live. Check: one request with an `Origin` header.
- Whether the repository that would publish the app is public (GitHub Pages and free Actions need that on a free account): not checked. Check: the repository's settings page.
- The linear-in-logs simplification of the curve fit (section 1) assumes a multiplicative mileage adjustment, which the README leaves unspecified. Check: settle the mileage term's form when the engine is written.

## Blocked or unread

- `https://api.github.com/repos/r-wasm/webr/releases?per_page=5`: HTTP 403 from this cloud session's own network policy ("GitHub access to this repository is not enabled for this session"), not from GitHub. It mattered for which webR and R versions are current. Not retried with another tool. Amelia can allow it, or the webR releases page can be read in a browser.
- https://support.posit.co/hc/en-us/articles/217592947-What-are-the-limits-of-the-shinyapps-io-Free-plan : HTTP 403. It would have given shinyapps.io free-plan constraints in detail. Not retried.
- https://connect.posit.cloud/plans : HTTP 200 with a JavaScript shell and no plan text (an empty body for this purpose). It holds the current Connect Cloud limits and prices. Not retried.
- https://posit.co/products/cloud/shinyapps/pricing/ : HTTP 404 (a guessed URL; the pricing is on https://www.shinyapps.io/ instead).
- https://shiny.posit.co/py/docs/shinylive.html : HTTP 404 (old URL; the page read is https://shiny.posit.co/py/get-started/shinylive.html).

No API calls were made with a key or demo key.
API calls made under the "limited calls to no-account APIs" allowance: one, to https://www.fueleconomy.gov/ws/rest/vehicle/menu/year (no Accept header, 2026-12-02 18:37 UTC); no 429.
Static files fetched from the webR repository and CDN: the three `PACKAGES` indexes, 68 HEAD requests for package binary sizes, and 7 HEAD requests for webR core files (two of which, `webR.wasm` and a `vfs/` path, answered 403 because those guessed paths do not exist there; not retried).

## Deferred and open questions

Full wording; Amelia decides each unless it says otherwise.

- Which platform to build on: plain JavaScript static page, R via Shinylive on GitHub Pages, or a regular Shiny app (this memo recommends Shinylive; the decision is Amelia's).
- Whether first-load size of tens of megabytes is acceptable for the website's "fun" section, or whether a quick-loading page matters enough to choose plain JavaScript.
- Whether to keep slow-moving values (Fed rate, Experian tiers, Nebraska rates and fees) in a dated settings table refreshed by hand, and how often.
- Whether to add a scheduled GitHub Actions build that refreshes EIA prices with the key as a repository secret, given that scheduled workflows stop after 60 days without repository activity in a public repository.
- Whether storing a depreciation curve fitted from MarketCheck results counts as a "derivative database" under MarketCheck's terms section 5.1.4, so that the fit must be redone from live calls in every session.
- Whether a public page may spend Amelia's MarketCheck quota through a proxy at all (terms 3.2 and 5.1.1), and if so which proxy host, which is another account (Cloudflare or similar).
- Whether a Posit account (shinyapps.io or Connect Cloud) is acceptable if option 3 is chosen.
- Whether to run the three cheap checks that would firm up option 2 before deciding: a minimal Shinylive export loading the needed packages, a cold-load timing, and one `download.file()` call each to EPA and vPIC from inside it. Running them is code in `_scratch`, not in the repository; Amelia decides whether an agent does it.
- Deferred by me: self-hosting Shiny Server, other static hosts (Netlify and similar) and other proxy hosts were not researched; whether to look at them is Amelia's call.
- Deferred by me: plain JavaScript chart libraries and their sizes were not compared, since option 1's size depends on that choice.

## For other parts

- Part E (fixtures): the EPA web service returns XML by default and JSON only with an `Accept: application/json` header (2026-12-02); if any fixture models an EPA lookup, say which format it assumes.
- Part D (gap research, question 4): if a Nebraska gas price source is machine-readable, whether it sends a CORS header decides whether a static page can read it live.
- Part C (verify depreciation and running costs): MarketCheck terms re-read 2026-12-02, "Last updated Oct 20, 2026", sections 1.3, 5.1.4, 7.1 and 7.2 quoted in finding 2.

## Sources

All accessed 2026-12-02.

- https://repo.r-wasm.org/bin/emscripten/contrib/4.5/PACKAGES (also the 4.4 and 4.6 indexes, same path pattern)
- https://repo.r-wasm.org/bin/emscripten/contrib/4.5/ (package binaries; HEAD requests only, listed in `sizes_4.5.txt`)
- https://webr.r-wasm.org/latest/R.wasm (HEAD; also `R.js`, `R.bin.wasm`, `R.bin.data`, `webr.mjs`)
- https://docs.r-wasm.org/webr/latest/ (webR 0.6.2-dev documentation)
- https://docs.r-wasm.org/webr/latest/networking.html
- https://docs.r-wasm.org/webr/latest/packages.html
- https://posit-dev.github.io/r-shinylive/ (shinylive 0.5.0)
- https://cran.r-project.org/package=shinylive (version 0.5.0, published 2026-06-08)
- https://shiny.posit.co/py/get-started/shinylive.html (undated)
- https://www.tidyverse.org/blog/2024/10/shinylive-0-8-0/ (October 2024)
- https://developers.marketcheck.com/terms (last updated 2026-10-20)
- https://www.fueleconomy.gov/ws/rest/vehicle/menu/year (one call, headers and first bytes)
- https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits
- https://docs.github.com/en/actions/concepts/billing-and-usage
- https://docs.github.com/en/actions/concepts/security/secrets
- https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- https://www.shinyapps.io/
- https://docs.posit.co/connect-cloud/user/account/plans.html
- https://docs.posit.co/connect-cloud/whats-new/posts/2024-12-01-connect-cloud-beta.html (December 2024)
- https://docs.posit.co/connect-cloud/how-to/r/llm-shiny-r.html
- https://developers.cloudflare.com/workers/platform/pricing/
- https://nodejs.org/api/test.html (v26.14.0 documentation)
- WebSearch, "Shinylive limitations secrets visible source code download size load time" and "Posit Connect Cloud free plan limits pricing secret variables Shiny" (snippets only, used to find the pages above; the $19 Basic price is snippet only, not opened)
- Research notes read for the needs table: `cairns/car-shopping/research/2026-12-01-running-costs-data.md`, `2026-12-01-depreciation.md`, `2026-12-01-financing.md`, `2026-12-01-nebraska-taxes-fees.md`; and `cairns/car-shopping/README.md`
