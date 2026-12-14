# Validation and test boundaries

## Version 0.2.0-rc5

This maintenance release follows [0.2.0-rc4](https://github.com/Dreamboat7777/crunchco-holiday-rush/commit/117a130253c8d638de5bb2d3a154a1f51766ec10). Results below identify the build and the test method.

### Authenticated browser run on 14 December 2026

The maintenance build ran in a new isolated SCO instance on an Apple Silicon Mac, using the verified official dataset. The build still carried the rc4 version label when tested. Its source matched the 56-file maintenance manifest, including revision 2 of the internal browser test suite. The public package changes version labels, documentation and test packaging. It leaves the executable dashboard logic, API handlers, inventory and purchase rules, and import and weather logic unchanged.

The operator signed in through the local IRIS portal. The browser issued real same-origin requests to `/csp/sc/crunchco/api/v1`. The results page showed **391 passed, 0 failed, 0 skipped**. We counted 391 distinct results on the page. No historical replay, direct method call or simulated session contributed to that count.

| HTTP contract | Passed | Failed |
| --- | ---: | ---: |
| Next-expiring lot over 24 products and 8 cutoff and threshold combinations | 192 | 0 |
| Eligible aggregate over the same combinations | 192 | 0 |
| Unknown product, missing product, invalid date, negative days, duplicate product parameter and wrong method | 6 | 0 |
| Full warehouse | 1 | 0 |

The checks required the expected status, JSON content, response headers and business values. The six negative cases expected one 404, four 400 responses and one 405. Separately, all four API routes rejected anonymous GET requests with HTTP 401.

In the live Warehouse view we checked six suppliers, 91 late customer orders, inventory totals and an open humidity Issue with a stale observation warning. The order dashboard showed 300 of 300 units received on the default purchase line, on time against the requested date and late against the committed date.

| PART006 business cutoff with 21 days | First eligible quantity | Eligible total |
| --- | ---: | ---: |
| 2026-12-11 00:00:00 | 250 | 2,670 |
| 2026-12-19 23:59:59 and 2026-12-20 00:00:00 | 250 | 2,670 |
| 2026-12-20 12:45:59 | 250 | 2,670 |
| 2026-12-20 12:46:00 | 790 | 2,420 |
| 2026-12-20 12:48:00 | 670 | 1,630 |
| 2028-01-01 00:00:00 | None | 0 |

A changed product required a fresh query. The empty state cleared the prior lot. The two public dashboards and their API links support these manual checks. The browser test page, its internal regression runner, the host unit test module and raw reports are excluded from the release. See [First local IRIS login](README.md#first-local-iris-login) and [Verification commands](README.md#verification-commands) for the checks included here.

### Public package check

An independent export of the 52 release files started with an empty runtime and SC database. Setup used cached vendor images, the verified 17-file dataset directory and the pinned upstream gateway download. All 30,938 rows loaded and a repeat added zero. All 17 dataset checks and the backend verification command passed, including 1,510 purchase orders, three cubes, five native KPIs and 28 weather checks. The four API routes again returned 401 without a session. This export had no separate signed-in browser run.

The packaging review compared the release against the maintenance build. It verified the dashboard scripts and API code byte for byte, checked the generated CSP pages, and confirmed the only changes to startup and page-generation scripts were removal of the test page and its console instructions. The release notes and labels identify the new package. The verification summary was added after the package check.

## Maintenance checks on 14 December 2026

Tests used a separate SCO deployment on macOS Apple Silicon. The Compose project, loopback ports, bind mounts and database were independent of the retained rc4 instance. The automated backend checks did not require a browser session.

| Area | Observed result |
| --- | --- |
| Downloads | An empty staging directory fetched all 17 CSVs and LICENSE from commit `90f15b90705043aab2cd79092db925acc3604a62`. A second download using the official ZIP reproduced all 18 file hashes. The pinned Gateway template passed both byte checks. |
| Setup and input validation | 13 host tests passed in normal and optimized Python. 17 dataset checks passed, including archive membership, integrity, timeout recovery and failure handling. A second checkout with the same project name and a second project using the same checkout both stopped at the ownership check. |
| Import and restart | All 17 tables started empty. 30,938 rows were inserted and 92,556 references checked. A second insert added zero rows. All column and internal-ID fingerprints matched. A later startup verified the existing data without reimporting. |
| Corruption checks | Rejected same-count value changes, duplicate inventory UIDs, a missing order line, a wrong supplier and a wrong customer. |
| Stock APIs | 192 single-lot and 192 aggregate checks, 16 request errors and 8 stock edges passed. Equal expiries use UID order. Stock at the exact cutoff plus the threshold is excluded. |
| Purchases | 1,510 orders, 2,974 purchase lines and 2,786 shipment lines were checked against the pinned inputs. Duplicate response IDs and missing or mismatched lines fail validation. |
| Operations | 12 supplier KPI groups, 3 sales cutoffs and 8 ordered-value groups matched independent calculations. Three native cubes and five KPI definitions were checked. |
| Inventory | At `2026-12-11T00:00:00` and 21 days, physical 122,783, expired 5,091, within threshold 61,189, eligible 56,503. PART006 had 2,670 eligible units and a 250-unit selected lot. |
| Weather | A live Open-Meteo fetch returned 71% current and 96% forecast peak. A native Issue opened. A repeat refresh reused the observation. 28 weather checks covered hourly coverage, invalid values, freshness, closure, reopening, revisions and rollback. |
| Isolation | Temporary stock and weather fixtures were rolled back. All imported table fingerprints remained unchanged. Without a login, the three pages returned login forms and all four REST GET routes returned HTTP 401. |
| Browser | The local Chrome harness passed 47 checks including reproductions against the old UI, invalid input, stale response prevention, partial failures, lot details and three pages at eight widths from 320 to 1280 pixels. It used recorded responses. |
| Final page logic | 13 Node.js response checks passed, including the later product and purchase ID guards. All 391 saved responses passed the final validators. The case definitions matched rc4. All 25 altered responses were rejected. |

The browser simulations and saved-response checks above ran before the authenticated test. They are separate regression checks and do not count as live HTTP results.

For a local timing comparison, each of four business cutoffs had one warm-up and three measured backend queries. The median of their four medians moved from 111.65 ms to 43.7 ms. Every non-weather result field had the same digest. Weather was included in query time and excluded from equality checks because its age changes. These are local measurements with cached vendor images.

## Historical authenticated run on 11 December 2026

A reviewer used the normal IRIS browser session on the retained rc4 instance. Its downloaded acceptance report identified release `0.2.0-rc4`, API base `/csp/sc/crunchco/api/v1`, and **391 passed, zero failed**. The run finished at 01:31:55 UTC and covered 192 single lots, 192 aggregates, six error contracts and one warehouse query.

The live Warehouse observations included 122,783 physical units, supplier reliability, a humidity Issue with a stale-weather warning, and PART006 aggregate 2,670 versus selected lot 250 Each. Live error recovery and lot expansion were not separately recorded that day.

An independent empty clone also completed setup and backend verification on 11 December. That clone downloaded the fixed data and reused cached vendor images. It did not repeat login. The published setup used a manual preparatory step for the Gateway template. The maintenance scripts now automate that verified step.

## Scope and limits

The tested images are SCO Community `2026.1-1.7.3` and Web Gateway `2026.1`. Linux and Windows startup remain untested. The dashboard uses CSP with native SCO Business KPIs and Analytics Cubes. Weather refresh is explicit and uses Embedded Python and native Issue Management. Outdoor humidity is a proxy for risk. The strict expiry rule is an application convention. No contest ruling, Technology Bonus or organizer approval is inferred.
