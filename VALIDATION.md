# Validation for 0.2.0-rc4

Source: [Dreamboat7777/crunchco-holiday-rush](https://github.com/Dreamboat7777/crunchco-holiday-rush). These results describe the tested release and their scope; they do not imply approval by the contest organizers.

## Authenticated HTTP and live Warehouse

On 11 December 2026, an independent reviewer ran `/csp/sc/CrunchCo.FullAcceptance.cls` through a normal authenticated IRIS browser session. The downloaded report identified release `0.2.0-rc4`, API base `/csp/sc/crunchco/api/v1`, and **391 passed, zero failed**, with all individual results passing and no redirects. The run finished at 01:31:55 UTC.

The requests covered 192 next-expiring single-lot cases, 192 aggregate cases, six HTTP error-contract cases and the warehouse query. These were real HTTP requests, separate from direct class tests. HTML sign-in responses, redirects, incorrect status codes and missing response headers are test failures.

Live Warehouse observations confirmed physical inventory 122,783, supplier reliability, a humidity Issue with a stale-weather warning, and PART006 aggregate eligible inventory 2,670 versus the selected single lot of 250 Each. Live error recovery and lot expansion were not separately recorded in this observation. A stale weather warning is not a fresh all-clear.

## Clean-clone setup and backend suite

An independent empty clone with no runtime, data or evidence directories completed the documented rc4 startup and backend verification on 11 December 2026. All 17 CSVs and the license were downloaded from the pinned official commit, rather than copied from a local data cache. The vendor Docker images were already cached.

| Check | Result |
| --- | --- |
| Source download | 18 verified downloads from fixed official commit `90f15b90705043aab2cd79092db925acc3604a62` |
| Import | 17 initially empty tables; 30,938 rows; 92,556 references checked |
| Idempotence | Repeat import inserted zero rows; every mapped value and internal ID unchanged |
| Integrity rejection | Same-count content changes, duplicate inventory UIDs and shipment lines without corresponding PO lines rejected |
| Dataset preparation | Seven checks passed: offline input, verified cache, invalid/missing input and interrupted-download atomicity |
| Lot and aggregate | 192 next-lot cases and 192 aggregate regression cases passed |
| Request and inventory edges | 12 request-validation cases and seven zero/negative/unknown-expiry and midnight/second-boundary cases passed |
| Purchase and supplier | All 1,510 purchase orders checked; 12 supplier KPI groups compared to independent source grouping |
| Analytics | Three Analytics Cubes and five native Business KPI definitions built and checked |
| Inventory | Physical 122,783; expired 5,091; within threshold 61,189; eligible 56,503; 91 late sales orders |
| Public weather | Open-Meteo response fetched, ingested and used to create a native humidity Issue |
| Weather lifecycle | 15 checks passed, including stale data, close/reopen, duplicates and provider revisions |
| Data preservation | Temporary edge/weather fixtures rolled back; all original imported records unchanged |
| Protected REST | Anonymous HTTP probes returned 401 without redirects |

Tested host: macOS 26.5.1, Apple Silicon arm64, Docker client/server 29.9.2, Compose 5.6.1 and host Python 3.13.0. Images: SCO Community `2026.1-1.7.3`, Web Gateway `2026.1`. Linux and Windows startup were not executed.

The independent clean-clone backend test did not repeat browser login. Its backend receipts are distinct from the authenticated HTTP/UI evidence on the retained instance. No account reset, password change or authentication bypass was used by the application or automated verification.

## Session-boundary repair

The prior standalone API application used a different session cookie path from the protected SC page application. rc4 moves browser REST calls to `/csp/sc/crunchco/api/v1`, inside the existing `/csp/sc/` path. The new application retains the page application's authentication and access policy. Unexpected policies fail closed; the original page, portal and legacy API applications are not overwritten. Cookie scope and login groups are not broadened, and anonymous access is not enabled.

This follows the vendor's [same-cookie-path session sharing](https://docs.intersystems.com/supplychain20261/csp/docbook/DocBook.UI.Page.cls?KEY=GCSP_authshare) documentation. The authenticated 391-request rerun confirms that the normal page session reaches the protected REST endpoints.

## Publication packaging and limits

Runtime application code, generated pages, setup/import scripts, tests, Compose and analytics configuration, and VERSION are unchanged from the accepted rc4 release. The public source tree is independent of development Git history and excludes raw acceptance reports, logs, runtime state, dataset files and account values. Documentation and packaging metadata point to the public repository.

The upstream Web Gateway service configuration is deliberately not bundled. README's preparatory command downloads it from a fixed upstream commit, verifies the download hash, and reproduces the exact accepted CRLF configuration bytes. The downloaded file remains ignored by Git. The application startup script is unchanged. The pinned upstream source, license and both hashes are recorded in `config/gateway/upstream.json`. The preparatory command was executed in a new isolated directory: the pinned download passed, the resulting configuration matched the accepted bytes, repeat preparation succeeded, and a changed existing configuration was rejected without replacement. The unchanged runtime-preparation script copied the expected configuration. No container restart was required for this packaging check.

The warehouse dashboard is custom CSP with native SCO Analytics Cubes and Business KPIs. Weather is an explicit external HTTP fetch and Embedded Python integration with native Issue Management; no separate SCO Data Integration pipeline, Interoperability Production or unattended schedule is claimed. Outdoor humidity is a risk proxy, not an indoor sensor. Strictly greater than the 21-day expiry boundary is the application's documented convention, not an organizer ruling. No Technology Bonus or organizer approval is claimed.
